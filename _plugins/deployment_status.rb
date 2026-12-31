# Build the public search, link and photo indexes from the pages Jekyll
# actually wrote. The writing apps use these same paths to verify a deployment.
require "json"
require "nokogiri"
require "addressable/uri"

module SiteIndexes
  module_function

  def links(body, page_url, baseurl)
    origin = Addressable::URI.parse("https://www.gapp.in#{page_url}")
    body.css("a[href]").filter_map do |anchor|
      href = anchor["href"].strip
      next if href.empty? || href.start_with?("#", "?")
      url = origin.join(href)
      next unless %w[http https].include?(url.scheme) && %w[gapp.in www.gapp.in].include?(url.host&.downcase)

      path = url.path.empty? ? "/" : url.path
      path = path.delete_prefix(baseurl) if path.start_with?("#{baseurl}/")
      path unless path == page_url
    rescue Addressable::URI::InvalidURIError
      nil # A malformed hand-written link does not invalidate the article.
    end.uniq
  end

  def write(site)
    pages = {}
    albums = []
    search = []
    # Search keeps its existing ordering and type labels.
    groups = {
      "blog" => site.posts.docs.reverse,
      "roundup" => site.collections.fetch("roundup").docs,
      "wiki" => site.collections.fetch("wiki").docs,
      "project" => site.collections.fetch("projects").docs,
      "page" => site.pages
    }
    groups.each do |kind, items|
      items.each do |item|
        next unless item.write? && item.output_ext == ".html" && File.file?(item.destination(site.dest))
        next if item.data["published"] == false || item.data["search"] == false || item.data["hidden"]
        next if item.relative_path.start_with?("_drafts/")

        album = item.data["layout"] == "album"
        next if item.is_a?(Jekyll::PageWithoutAFile) && !album
        path = album ? nil : item.relative_path.delete_prefix("/")
        pages[path] = item.url if path
        title = item.data["title"]
        next if title.to_s.empty?

        type = kind == "blog" ? "blog · #{item.date.year}" : kind
        body = Nokogiri::HTML5.fragment(item.content)
        body.css("script, style, .youtube-open").remove
        content = body.text
        if album
          type = "album"
          summary = item.data["summary"]
          content = "#{summary} #{content}"
          photos = item.data["images"].reject { |entry| entry["video"] }
          albums << { title: title, url: item.url, summary: summary, cover: item.data["cover"],
                      images: photos.map { |photo| photo.slice("url", "caption") } }
        end
        search << { title: title, url: item.url, type: type, path: path,
                    content: content.gsub(/\s+/, " ").strip,
                    links: links(body, item.url, site.config["baseurl"].to_s) }
      end
    end
    File.write(File.join(site.dest, "search.json"), JSON.generate(search))
    FileUtils.mkdir_p(File.join(site.dest, "albums"))
    File.write(File.join(site.dest, "albums", "library.json"), JSON.generate(albums))
    revision = ENV["GITHUB_SHA"]
    return unless revision && revision.match?(/\A[0-9a-f]{40}\z/)

    File.write(File.join(site.dest, "deployment.json"), JSON.generate({ commit: revision, pages: pages }))
  end
end

Jekyll::Hooks.register(:site, :post_write) { |site| SiteIndexes.write(site) }

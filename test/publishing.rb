# Run with bundle exec ruby test/publishing.rb
require "jekyll"
require "tmpdir"
require "json"
require "nokogiri"

# Exercise Jekyll's actual filters, post-convert and post-write hooks on a
# throwaway site. Tests must work independently of the blog owner's content.
Dir.mktmpdir("gapp-publishing") do |src|
  root = File.expand_path("..", __dir__)
  %w[_config.yml _plugins _layouts _includes].each { |name| FileUtils.cp_r(File.join(root, name), src) }
  write = lambda do |file, body|
    path = File.join(src, file)
    FileUtils.mkdir_p(File.dirname(path))
    File.write(path, body)
  end

  write.call("now.md", "---\ntitle: Now\npermalink: /now/\n---\n[Wiki](/wiki/)\n")
  write.call("wiki/index.md", "---\ntitle: Wiki\n---\n[Note](/wiki/note/)\n")
  write.call("_wiki/note.md", <<~MD)
    ---
    title: Note
    ---
    [Now](https://gapp.in/now/?a=1#where) [Now](/now/) [Wiki](../)
    [External](https://example.org/) [Anchor](#reader)
    [Project]({{ '/projects/demo/' | relative_url }})
  MD
  write.call("_wiki/secret.md", "---\ntitle: Secret\nsearch: false\n---\nPrivate note\n")
  write.call("_projects/demo.md", <<~MD)
    ---
    title: Demo
    project_url: /demo/
    source_url: https://example.org/code
    download_url: https://example.org/build?a=1&b=2
    ---
    Body
  MD
  write.call("_posts/2025-01-01-demo.md", <<~MD)
    ---
    title: Demo
    image: /assets/albums/new_trip/0002.jpg
    ---
    <div data-youtube-shape="portrait"><iframe src="https://www.youtube.com/embed/rATUO72cLQg?start=90"></iframe></div>

    *A caption*

    <iframe src="https://example.org/embed/FRxrnyYaNuc"></iframe>
  MD
  write.call("_roundup/2026-W50.md", <<~MD)
    ---
    title: Week
    glean_issue: "2026-W50"
    glean_revision: 3
    ---
    ### [16 ants](https://youtube.com/shorts/FRxrnyYaNuc?si=extra)

    <div class="roundup-video" style="aspect-ratio:16/9;">
    <iframe src="https://www.youtube-nocookie.com/embed/FRxrnyYaNuc"></iframe>
    </div>

    ### [Second link](https://youtube.com/shorts/FRxrnyYaNuc)

    <div class="roundup-video" data-youtube-shape="landscape"><iframe src="https://www.youtube-nocookie.com/embed/FRxrnyYaNuc"></iframe></div>
  MD
  write.call("assets/albums/new_trip/0001.mp4", "")
  write.call("assets/albums/new_trip/0002.jpg", "")
  write.call("assets/albums/new_trip/album.json", JSON.generate(items: { "0002.jpg" => "Arrival" }))
  write.call("assets/albums/clips/0001.mp4", "")
  write.call("albums/index.html", File.read(File.join(root, "albums/index.html")))
  %w[ordered fallback malformed portrait].each do |album|
    %w[0001.jpg 0002.mov 0003.JPG 0004.mp4].each { |name| write.call("assets/albums/#{album}/#{name}", "") }
  end
  write.call("assets/albums/ordered/directory.jpg/nested.jpg", "")
  write.call("assets/albums/ordered/album.json", JSON.generate(
    order: ["0004.mp4", "0003.JPG", "0004.mp4", "deleted.jpg", "album.json", "directory.jpg",
            "../new_trip/0002.jpg", nil, 3],
    cover: "0001.jpg", items: { "0003.JPG" => "Sunrise" }
  ))
  write.call("assets/albums/fallback/album.json", JSON.generate(
    order: %w[0002.mov 0003.JPG], cover: "0002.mov"
  ))
  write.call("assets/albums/malformed/album.json", JSON.generate(order: "0003.JPG", cover: "../ordered/0003.JPG"))
  write.call("assets/albums/portrait/album.json", JSON.generate(cover: "0003.JPG"))

  ENV["GITHUB_SHA"] = "a" * 40
  dest = File.join(src, "_site")
  config = Jekyll.configuration("source" => src, "destination" => dest, "baseurl" => "/test",
                                "plugins_dir" => File.join(src, "_plugins"), "quiet" => true)
  Jekyll::Site.new(config).process
  json = ->(path) { JSON.parse(File.read(File.join(dest, path))) }
  html = ->(path) { Nokogiri::HTML5(File.read(File.join(dest, path, "index.html"))) }

  pages = json.call("deployment.json").fetch("pages")
  raise "Missing standalone URLs" unless pages["now.md"] == "/now/" && pages["wiki/index.md"] == "/wiki/"
  search = json.call("search.json").to_h { |e| [e["path"], e] }
  raise "Unlisted page" if search.key?("_wiki/secret.md")
  raise "Internal links" unless search.fetch("_wiki/note.md")["links"] == %w[/now/ /wiki/ /projects/demo/]
  albums = json.call("albums/library.json").to_h { |a| [a["title"], a] }
  raise "Video-only album" unless albums["Clips"]["images"].empty? && albums["Clips"]["cover"].nil?
  trip = albums.fetch("New Trip")
  raise "Photo cover" unless trip["cover"] == "/assets/albums/new_trip/0002.jpg"
  raise "Photo caption" unless trip["images"] == [{ "url" => trip["cover"], "caption" => "Arrival" }]

  grid = html.call("albums/ordered").css(".photo-item")
  raise "Mixed gallery order" unless grid.map { |a| a["href"] } ==
    %w[0004.mp4 0003.JPG 0001.jpg 0002.mov].map { |name| "/test/assets/albums/ordered/#{name}" }
  raise "Caption moved" unless grid[1]["data-caption"] == "Sunrise"
  ordered = albums.fetch("Ordered")
  raise "Photo library order" unless ordered["images"].map { |img| img["url"] } ==
    %w[/assets/albums/ordered/0003.JPG /assets/albums/ordered/0001.jpg]
  raise "Photo library cover" unless ordered["cover"] == "/assets/albums/ordered/0001.jpg"
  card = html.call("albums").at_css('a[href="/test/albums/ordered/"] img')
  raise "Album card cover" unless card["src"] == "/test#{ordered['cover']}"
  raise "First displayed photo" unless albums.fetch("Fallback")["cover"] == "/assets/albums/fallback/0003.JPG"
  raise "Malformed order or cover" unless albums.fetch("Malformed")["cover"] == "/assets/albums/malformed/0001.jpg"
  portrait = albums.fetch("Portrait")
  raise "Cover should not reorder photos" unless portrait["cover"] == "/assets/albums/portrait/0003.JPG" &&
    portrait["images"].first["url"] == "/assets/albums/portrait/0001.jpg"

  project = html.call("projects/demo")
  urls = project.css(".project-links a").map { |a| a["href"] }
  raise "Project URLs" unless urls == ["/test/demo/", "https://example.org/code", "https://example.org/build?a=1&b=2"]
  post = html.call("blog/demo")
  raise "Featured image" unless post.at_css(".post-image")["src"] == "/test#{trip['cover']}"
  player = post.at_css(".youtube-card.is-portrait .youtube-play")
  raise "Start and fallback" unless player["data-player"].end_with?("&start=90") && player["href"].end_with?("&t=90s")
  raise "Unrelated embed" unless post.css("iframe").map { |f| f["src"] } == ["https://example.org/embed/FRxrnyYaNuc"]
  raise "Caption" unless post.at_css(".prose em").text == "A caption"

  issue = html.call("roundup/2026-W50")
  raise "Glean revision" unless issue.at_css('meta[name="glean-revision"]')["content"] == "3"
  raise "Deferred playback" if issue.at_css("iframe")
  raise "Legacy Shorts" unless issue.css(".youtube-card").map { |c| c.classes.include?("is-portrait") } == [true, false]
  raise "Lazy poster" unless issue.at_css(".youtube-play img")["loading"] == "lazy"
  puts "Publishing checks passed"
end

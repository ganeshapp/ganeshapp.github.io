# Swap YouTube embeds for plain links before the browser can request a player.
# The source Markdown remains portable to other Jekyll sites and Glean.
require "nokogiri"
require "cgi"

module YouTube
  module_function

  EMBED = %r{\Ahttps?://(?:www\.)?youtube(?:-nocookie)?\.com/embed/([A-Za-z0-9_-]{11})/?(?:\?([^#]*))?(?:#.*)?\z}i

  def portrait?(frame, wrapper, id)
    shape = wrapper["data-youtube-shape"]
    return shape == "portrait" if %w[landscape portrait].include?(shape)

    # Older Glean issues used 16:9 for every video. Their heading retains
    # the actual Shorts URL. Match the same video, never an unrelated link.
    if wrapper.classes.include?("roundup-video")
      link = wrapper.previous_element&.at_css("a[href]")
      return true if link && link["href"].match?(%r{\Ahttps?://(?:(?:www|m)\.)?youtube\.com/shorts/#{id}(?:[/?#]|\z)}i)
    end
    # Older JekyllPress posts encode the shape in the iframe dimensions.
    (frame["width"].to_i.positive? && frame["height"].to_i > frame["width"].to_i) ||
      frame["style"].to_s.match?(%r{aspect-ratio:\s*9\s*/\s*16\b})
  end

  def preview(frame, wrapper, id, query)
    portrait = portrait?(frame, wrapper, id)
    start = CGI.parse(query.to_s)["start"].first
    time = start.to_s.match?(/\A[0-9]+\z/) ? start.to_i : 0
    watch = "https://www.youtube.com/watch?v=#{id}"
    watch += "&amp;t=#{time}s" if time.positive?
    embed = "https://www.youtube-nocookie.com/embed/#{id}?autoplay=1&amp;playsinline=1"
    embed += "&amp;start=#{time}" if time.positive?
    title = frame["title"].to_s.strip
    title = "YouTube video" if title.empty?
    if wrapper.classes.include?("roundup-video")
      heading = wrapper.previous_element
      title = heading.at_css("a")&.text || title if heading&.name == "h3"
    end
    <<~HTML
      <span class="youtube-card#{' is-portrait' if portrait}">
        <a class="youtube-play" href="#{watch}" data-player="#{embed}" aria-label="Play #{CGI.escapeHTML(title)}">
          <img loading="lazy" decoding="async" alt="" src="https://i.ytimg.com/vi/#{id}/hqdefault.jpg">
          <span class="play-badge" aria-hidden="true"><span class="play-disc">
            <svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor"><path d="M8 5v14l11-7z"/></svg>
          </span></span>
        </a>
        <a class="youtube-open" href="#{watch}">Watch on YouTube</a>
      </span>
    HTML
  end

  def render(html)
    return html unless html.include?("<iframe") && html.include?("youtube")
    body = Nokogiri::HTML5.fragment(html)
    changed = false
    body.css("iframe[src]").each do |frame|
      match = EMBED.match(frame["src"])
      next unless match
      wrapper = frame.parent
      card = preview(frame, wrapper, match[1], match[2])
      # Replace the generated div as a unit to remove inline 16:9 styles.
      if wrapper.name == "div" && wrapper.element_children.length == 1 && wrapper.text.strip.empty? &&
         (wrapper["data-youtube-shape"] || wrapper.classes.include?("roundup-video"))
        wrapper.replace(card)
      else
        frame.replace(card)
      end
      changed = true
    end
    changed ? body.to_html : html
  end
end

Jekyll::Hooks.register [:documents, :pages], :post_convert do |item|
  next unless item.output_ext == ".html"
  item.content = YouTube.render(item.content)
end

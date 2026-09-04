# frozen_string_literal: true

require "erb"

module JekyllDeskcrew
  # Builds the widget <script> tag from the `deskcrew` block of _config.yml.
  # Every value is validated, then HTML-escaped; a missing or malformed key gives an
  # empty string, so a bad config never puts arbitrary markup on the page.
  module Tag
    KEY_FORMAT = /\Apub_[A-Za-z0-9]+\z/
    BOARD_FORMAT = /\A[a-z0-9-]+\z/
    COLOR_FORMAT = /\A#[0-9a-fA-F]{6}\z/
    APP_URL = "https://deskcrew.io"

    module_function

    def build(config)
      cfg = (config || {}).transform_keys(&:to_s)
      key = cfg["key"].to_s.strip
      return "" if cfg.key?("enabled") && !cfg["enabled"]
      return "" unless KEY_FORMAT.match?(key)

      attrs = { "src" => "#{APP_URL}/desk.js", "data-key" => key }
      board = cfg["board"].to_s.strip
      attrs["data-board"] = board if BOARD_FORMAT.match?(board) && !board.empty?
      color = cfg["color"].to_s.strip
      attrs["data-color"] = color if COLOR_FORMAT.match?(color)
      attrs["data-position"] = cfg["position"].to_s if %w[left right].include?(cfg["position"].to_s)
      greeting = cfg["greeting"].to_s.strip
      attrs["data-greeting"] = greeting[0, 120] unless greeting.empty?

      pairs = attrs.map { |k, v| %(#{k}="#{ERB::Util.html_escape(v)}") }
      "<script #{pairs.join(' ')} defer></script>"
    end

    def inject(html, tag)
      return html if tag.empty? || !html.is_a?(String)
      return html if html.include?("#{APP_URL}/desk.js")
      return html unless html =~ %r{</body>}i

      html.sub(%r{</body>}i) { "#{tag}\n</body>" }
    end
  end
end

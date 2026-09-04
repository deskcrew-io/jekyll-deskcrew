# frozen_string_literal: true

require "jekyll"
require "jekyll-deskcrew/version"
require "jekyll-deskcrew/tag"

# _config.yml:
#   plugins: [jekyll-deskcrew]
#   deskcrew:
#     key: pub_your_widget_key   # from your DeskCrew dashboard, Install page
#     board: your-board          # optional
#     color: "#4f46e5"           # optional
#     position: right            # optional, or left
#     greeting: "Hi! How can we help?"  # optional
#
# The widget tag is injected before </body> of every rendered page and document.
Jekyll::Hooks.register [:pages, :documents], :post_render do |item|
  next unless item.output_ext == ".html" || item.output_ext.nil?

  tag = JekyllDeskcrew::Tag.build(item.site.config["deskcrew"])
  item.output = JekyllDeskcrew::Tag.inject(item.output, tag)
end

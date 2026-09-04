# frozen_string_literal: true

require_relative "lib/jekyll-deskcrew/version"

Gem::Specification.new do |spec|
  spec.name        = "jekyll-deskcrew"
  spec.version     = JekyllDeskcrew::VERSION
  spec.authors     = ["DeskCrew"]
  spec.email       = ["support@deskcrew.io"]
  spec.summary     = "Live chat, AI support chatbot and help center widget for Jekyll sites (DeskCrew plugin, " \
                     "one line in _config.yml, free plan)."
  spec.description = "Add customer support to a Jekyll blog, docs site or product site: a live chat widget, an AI " \
                     "chatbot that answers from your knowledge base, a public help center, and support tickets " \
                     "with human-approved replies. The plugin injects the DeskCrew widget before </body> on every " \
                     "generated page and post through a post_render hook, configured entirely from _config.yml, " \
                     "no layout or include edits. Works with Minima, Just the Docs, Chirpy, al-folio and any theme; " \
                     "builds on Netlify, Cloudflare Pages, Vercel and GitHub Actions. Free plan, no credit card. " \
                     "An alternative to Tawk.to, Crisp, Intercom or Disqus-style support widgets for static sites."
  spec.homepage    = "https://deskcrew.io/integrations/jekyll"
  spec.license     = "MIT"
  spec.required_ruby_version = ">= 2.7"
  spec.metadata = {
    "homepage_uri" => "https://deskcrew.io/integrations/jekyll",
    "documentation_uri" => "https://deskcrew.io/integrations/jekyll",
    "source_code_uri" => "https://github.com/webmilmind1/jekyll-deskcrew",
    "bug_tracker_uri" => "https://github.com/webmilmind1/jekyll-deskcrew/issues",
    "rubygems_mfa_required" => "true"
  }
  spec.files = Dir["lib/**/*.rb", "README.md", "LICENSE.txt"]
  spec.require_paths = ["lib"]
  spec.add_dependency "jekyll", ">= 3.9", "< 5"
end

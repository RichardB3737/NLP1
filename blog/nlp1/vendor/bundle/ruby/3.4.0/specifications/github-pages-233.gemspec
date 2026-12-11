# -*- encoding: utf-8 -*-
# stub: github-pages 233 ruby lib

Gem::Specification.new do |s|
  s.name = "github-pages".freeze
  s.version = "233".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.require_paths = ["lib".freeze]
  s.authors = ["GitHub, Inc.".freeze]
  s.date = "2026-11-03"
  s.description = "Bootstrap the GitHub Pages Jekyll environment locally.".freeze
  s.email = "support@github.com".freeze
  s.executables = ["github-pages".freeze]
  s.files = ["bin/github-pages".freeze]
  s.homepage = "https://github.com/github/pages-gem".freeze
  s.licenses = ["MIT".freeze]
  s.required_ruby_version = Gem::Requirement.new(">= 2.3.0".freeze)
  s.rubygems_version = "3.5.22".freeze
  s.summary = "Track GitHub Pages dependencies.".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("jekyll".freeze, ["= 3.10.0".freeze])
  s.add_runtime_dependency("jekyll-sass-converter".freeze, ["= 1.5.2".freeze])
  s.add_runtime_dependency("kramdown".freeze, ["= 2.4.0".freeze])
  s.add_runtime_dependency("kramdown-parser-gfm".freeze, ["= 1.1.0".freeze])
  s.add_runtime_dependency("jekyll-commonmark-ghpages".freeze, ["= 0.5.1".freeze])
  s.add_runtime_dependency("liquid".freeze, ["= 4.0.4".freeze])
  s.add_runtime_dependency("rouge".freeze, ["= 3.30.0".freeze])
  s.add_runtime_dependency("github-pages-health-check".freeze, ["= 1.18.2".freeze])
  s.add_runtime_dependency("jekyll-redirect-from".freeze, ["= 0.17.0".freeze])
  s.add_runtime_dependency("jekyll-sitemap".freeze, ["= 1.4.0".freeze])
  s.add_runtime_dependency("jekyll-feed".freeze, ["= 0.18.0".freeze])
  s.add_runtime_dependency("jekyll-gist".freeze, ["= 1.5.0".freeze])
  s.add_runtime_dependency("jekyll-paginate".freeze, ["= 1.1.0".freeze])
  s.add_runtime_dependency("jekyll-coffeescript".freeze, ["= 1.2.2".freeze])
  s.add_runtime_dependency("jekyll-seo-tag".freeze, ["= 2.9.1".freeze])
  s.add_runtime_dependency("jekyll-github-metadata".freeze, ["= 2.16.1".freeze])
  s.add_runtime_dependency("jekyll-avatar".freeze, ["= 0.8.0".freeze])
  s.add_runtime_dependency("jekyll-remote-theme".freeze, ["= 0.6.2".freeze])
  s.add_runtime_dependency("jekyll-include-cache".freeze, ["= 0.2.1".freeze])
  s.add_runtime_dependency("jemoji".freeze, ["= 0.13.0".freeze])
  s.add_runtime_dependency("jekyll-mentions".freeze, ["= 1.6.0".freeze])
  s.add_runtime_dependency("jekyll-relative-links".freeze, ["= 0.6.1".freeze])
  s.add_runtime_dependency("jekyll-optional-front-matter".freeze, ["= 0.3.2".freeze])
  s.add_runtime_dependency("jekyll-readme-index".freeze, ["= 0.3.0".freeze])
  s.add_runtime_dependency("jekyll-default-layout".freeze, ["= 0.1.5".freeze])
  s.add_runtime_dependency("jekyll-titles-from-headings".freeze, ["= 0.5.3".freeze])
  s.add_runtime_dependency("minima".freeze, ["= 2.5.1".freeze])
  s.add_runtime_dependency("jekyll-swiss".freeze, ["= 1.0.0".freeze])
  s.add_runtime_dependency("jekyll-theme-primer".freeze, ["= 0.6.0".freeze])
  s.add_runtime_dependency("jekyll-theme-architect".freeze, ["= 0.2.0".freeze])
  s.add_runtime_dependency("jekyll-theme-cayman".freeze, ["= 0.2.0".freeze])
  s.add_runtime_dependency("jekyll-theme-dinky".freeze, ["= 0.2.0".freeze])
  s.add_runtime_dependency("jekyll-theme-hacker".freeze, ["= 0.2.0".freeze])
  s.add_runtime_dependency("jekyll-theme-leap-day".freeze, ["= 0.2.0".freeze])
  s.add_runtime_dependency("jekyll-theme-merlot".freeze, ["= 0.2.0".freeze])
  s.add_runtime_dependency("jekyll-theme-midnight".freeze, ["= 0.2.0".freeze])
  s.add_runtime_dependency("jekyll-theme-minimal".freeze, ["= 0.2.0".freeze])
  s.add_runtime_dependency("jekyll-theme-modernist".freeze, ["= 0.2.0".freeze])
  s.add_runtime_dependency("jekyll-theme-slate".freeze, ["= 0.2.0".freeze])
  s.add_runtime_dependency("jekyll-theme-tactile".freeze, ["= 0.2.0".freeze])
  s.add_runtime_dependency("jekyll-theme-time-machine".freeze, ["= 0.2.0".freeze])
  s.add_runtime_dependency("mercenary".freeze, ["~> 0.3".freeze])
  s.add_runtime_dependency("nokogiri".freeze, [">= 1.16.2".freeze, "< 2.0".freeze])
  s.add_runtime_dependency("terminal-table".freeze, ["~> 1.4".freeze])
  s.add_runtime_dependency("webrick".freeze, ["~> 1.8".freeze])
  s.add_development_dependency("jekyll_test_plugin_malicious".freeze, ["~> 0.2".freeze])
  s.add_development_dependency("pry".freeze, ["~> 0.10".freeze])
  s.add_development_dependency("rspec".freeze, ["~> 3.3".freeze])
  s.add_development_dependency("rubocop-github".freeze, ["= 0.20.0".freeze])
end

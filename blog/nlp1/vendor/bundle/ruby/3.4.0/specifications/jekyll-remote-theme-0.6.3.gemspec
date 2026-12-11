# -*- encoding: utf-8 -*-
# stub: jekyll-remote-theme 0.6.3 ruby lib

Gem::Specification.new do |s|
  s.name = "jekyll-remote-theme".freeze
  s.version = "0.6.3".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.metadata = { "bug_tracker_uri" => "https://github.com/benbalter/jekyll-remote-theme/issues", "changelog_uri" => "https://github.com/benbalter/jekyll-remote-theme/releases", "homepage_uri" => "https://github.com/benbalter/jekyll-remote-theme", "source_code_uri" => "https://github.com/benbalter/jekyll-remote-theme" } if s.respond_to? :metadata=
  s.require_paths = ["lib".freeze]
  s.authors = ["Ben Balter".freeze]
  s.date = "1980-01-02"
  s.description = "Jekyll plugin to build a site with any public GitHub-hosted theme, set via the remote_theme config key. Supported on GitHub Pages.".freeze
  s.email = ["ben.balter@github.com".freeze]
  s.homepage = "https://github.com/benbalter/jekyll-remote-theme".freeze
  s.licenses = ["MIT".freeze]
  s.required_ruby_version = Gem::Requirement.new(">= 3.0".freeze)
  s.rubygems_version = "4.0.20".freeze
  s.summary = "Jekyll plugin for building Jekyll sites with any GitHub-hosted theme".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("addressable".freeze, ["~> 2.0".freeze])
  s.add_runtime_dependency("jekyll".freeze, [">= 3.5".freeze, "< 5.0".freeze])
  s.add_runtime_dependency("jekyll-sass-converter".freeze, [">= 1.0".freeze, "< 4.0".freeze, "!= 2.0.0".freeze])
  s.add_runtime_dependency("openssl".freeze, [">= 3.1.2".freeze])
  s.add_runtime_dependency("rubyzip".freeze, [">= 1.3.0".freeze, "< 4.0".freeze])
  s.add_development_dependency("jekyll_test_plugin_malicious".freeze, ["~> 0.2".freeze])
  s.add_development_dependency("jekyll-theme-primer".freeze, ["~> 0.5".freeze])
  s.add_development_dependency("kramdown-parser-gfm".freeze, ["~> 1.0".freeze])
  s.add_development_dependency("pry".freeze, ["~> 0.11".freeze])
  s.add_development_dependency("rake".freeze, ["~> 13.0".freeze])
  s.add_development_dependency("rspec".freeze, ["~> 3.0".freeze])
  s.add_development_dependency("rubocop".freeze, ["~> 1.57".freeze])
  s.add_development_dependency("rubocop-jekyll".freeze, ["~> 0.14".freeze])
  s.add_development_dependency("base64".freeze, [">= 0".freeze])
  s.add_development_dependency("benchmark".freeze, [">= 0".freeze])
  s.add_development_dependency("ostruct".freeze, [">= 0".freeze])
  s.add_development_dependency("tsort".freeze, [">= 0".freeze])
  s.add_development_dependency("webmock".freeze, ["~> 3.0".freeze])
end

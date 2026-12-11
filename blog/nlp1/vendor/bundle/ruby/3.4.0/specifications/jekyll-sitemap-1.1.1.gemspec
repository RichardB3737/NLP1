# -*- encoding: utf-8 -*-
# stub: jekyll-sitemap 1.1.1 ruby lib

Gem::Specification.new do |s|
  s.name = "jekyll-sitemap".freeze
  s.version = "1.1.1".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.require_paths = ["lib".freeze]
  s.authors = ["GitHub, Inc.".freeze]
  s.date = "2017-04-12"
  s.email = "support@github.com".freeze
  s.homepage = "https://github.com/jekyll/jekyll-sitemap".freeze
  s.licenses = ["MIT".freeze]
  s.rubygems_version = "2.6.11".freeze
  s.summary = "Automatically generate a sitemap.xml for your Jekyll site.".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("jekyll".freeze, ["~> 3.3".freeze])
  s.add_development_dependency("jekyll-last-modified-at".freeze, ["= 0.3.4".freeze])
  s.add_development_dependency("rspec".freeze, ["~> 3.0".freeze])
  s.add_development_dependency("rake".freeze, [">= 0".freeze])
  s.add_development_dependency("bundler".freeze, ["~> 1.6".freeze])
  s.add_development_dependency("rubocop".freeze, [">= 0".freeze])
end

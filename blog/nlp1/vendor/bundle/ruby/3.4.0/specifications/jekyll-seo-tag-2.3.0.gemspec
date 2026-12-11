# -*- encoding: utf-8 -*-
# stub: jekyll-seo-tag 2.3.0 ruby lib

Gem::Specification.new do |s|
  s.name = "jekyll-seo-tag".freeze
  s.version = "2.3.0".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.metadata = { "allowed_push_host" => "https://rubygems.org" } if s.respond_to? :metadata=
  s.require_paths = ["lib".freeze]
  s.authors = ["Ben Balter".freeze]
  s.bindir = "exe".freeze
  s.date = "2017-08-24"
  s.email = ["ben.balter@github.com".freeze]
  s.homepage = "https://github.com/benbalter/jekyll-seo-tag".freeze
  s.licenses = ["MIT".freeze]
  s.rubygems_version = "2.6.11".freeze
  s.summary = "A Jekyll plugin to add metadata tags for search engines and social networks to better index and display your site's content.".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("jekyll".freeze, ["~> 3.3".freeze])
  s.add_development_dependency("bundler".freeze, ["~> 1.14".freeze])
  s.add_development_dependency("rspec".freeze, ["~> 3.5".freeze])
  s.add_development_dependency("html-proofer".freeze, ["~> 3.6".freeze])
  s.add_development_dependency("rubocop".freeze, ["~> 0.48".freeze])
end

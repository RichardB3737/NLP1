# -*- encoding: utf-8 -*-
# stub: jekyll-avatar 0.5.0 ruby lib

Gem::Specification.new do |s|
  s.name = "jekyll-avatar".freeze
  s.version = "0.5.0".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.require_paths = ["lib".freeze]
  s.authors = ["Ben Balter".freeze]
  s.date = "2017-09-05"
  s.email = ["ben.balter@github.com".freeze]
  s.homepage = "https://github.com/benbalter/jekyll-avatar".freeze
  s.licenses = ["MIT".freeze]
  s.rubygems_version = "2.5.1".freeze
  s.summary = "A Jekyll plugin for rendering GitHub avatars".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("jekyll".freeze, ["~> 3.0".freeze])
  s.add_development_dependency("bundler".freeze, ["~> 1.11".freeze])
  s.add_development_dependency("rake".freeze, ["~> 10.0".freeze])
  s.add_development_dependency("rspec".freeze, ["~> 3.0".freeze])
  s.add_development_dependency("rubocop".freeze, [">= 0".freeze])
end

# -*- encoding: utf-8 -*-
# stub: jekyll-redirect-from 0.12.1 ruby lib

Gem::Specification.new do |s|
  s.name = "jekyll-redirect-from".freeze
  s.version = "0.12.1".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.require_paths = ["lib".freeze]
  s.authors = ["Parker Moore".freeze]
  s.date = "2017-01-12"
  s.description = "Seamlessly specify multiple redirection URLs for your pages and posts".freeze
  s.email = ["parkrmoore@gmail.com".freeze]
  s.homepage = "https://github.com/jekyll/jekyll-redirect-from".freeze
  s.licenses = ["MIT".freeze]
  s.rubygems_version = "2.5.2".freeze
  s.summary = "Seamlessly specify multiple redirection URLs for your pages and posts".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("jekyll".freeze, ["~> 3.3".freeze])
  s.add_development_dependency("bundler".freeze, ["~> 1.3".freeze])
  s.add_development_dependency("rake".freeze, [">= 0".freeze])
  s.add_development_dependency("rspec".freeze, [">= 0".freeze])
  s.add_development_dependency("jekyll-sitemap".freeze, ["~> 0.8.1".freeze])
  s.add_development_dependency("rubocop".freeze, ["~> 0.43".freeze])
end

# -*- encoding: utf-8 -*-
# stub: jekyll-redirect-from 0.17.0 ruby lib

Gem::Specification.new do |s|
  s.name = "jekyll-redirect-from".freeze
  s.version = "0.17.0".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.require_paths = ["lib".freeze]
  s.authors = ["Parker Moore".freeze]
  s.date = "1980-01-02"
  s.email = ["parkrmoore@gmail.com".freeze]
  s.homepage = "https://github.com/jekyll/jekyll-redirect-from".freeze
  s.licenses = ["MIT".freeze]
  s.required_ruby_version = Gem::Requirement.new(">= 2.5.0".freeze)
  s.rubygems_version = "3.6.9".freeze
  s.summary = "Seamlessly specify multiple redirection URLs for your pages and posts".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("jekyll".freeze, [">= 3.3".freeze, "< 5.0".freeze])
  s.add_development_dependency("bundler".freeze, [">= 0".freeze])
  s.add_development_dependency("jekyll-sitemap".freeze, ["~> 1.0".freeze])
  s.add_development_dependency("rake".freeze, ["~> 13.0".freeze])
  s.add_development_dependency("rspec".freeze, ["~> 3.5".freeze])
  s.add_development_dependency("rubocop-jekyll".freeze, ["~> 0.13.0".freeze])
end

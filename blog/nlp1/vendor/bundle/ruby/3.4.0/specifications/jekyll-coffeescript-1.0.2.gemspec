# -*- encoding: utf-8 -*-
# stub: jekyll-coffeescript 1.0.2 ruby lib

Gem::Specification.new do |s|
  s.name = "jekyll-coffeescript".freeze
  s.version = "1.0.2".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.require_paths = ["lib".freeze]
  s.authors = ["Parker Moore".freeze]
  s.date = "2016-12-15"
  s.email = ["parkrmoore@gmail.com".freeze]
  s.homepage = "https://github.com/jekyll/jekyll-coffeescript".freeze
  s.licenses = ["MIT".freeze]
  s.rubygems_version = "2.5.2".freeze
  s.summary = "A CoffeeScript converter for Jekyll.".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("coffee-script-source".freeze, ["~> 1.11.1".freeze])
  s.add_runtime_dependency("coffee-script".freeze, ["~> 2.2".freeze])
  s.add_development_dependency("jekyll".freeze, [">= 2.0".freeze])
  s.add_development_dependency("bundler".freeze, ["~> 1.5".freeze])
  s.add_development_dependency("rake".freeze, [">= 0".freeze])
  s.add_development_dependency("rspec".freeze, [">= 0".freeze])
end

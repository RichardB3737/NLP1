# -*- encoding: utf-8 -*-
# stub: jekyll-mentions 1.2.0 ruby lib

Gem::Specification.new do |s|
  s.name = "jekyll-mentions".freeze
  s.version = "1.2.0".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.require_paths = ["lib".freeze]
  s.authors = ["GitHub, Inc.".freeze]
  s.date = "2016-08-29"
  s.email = "support@github.com".freeze
  s.homepage = "https://github.com/jekyll/jekyll-mentions".freeze
  s.licenses = ["MIT".freeze]
  s.rubygems_version = "2.6.6".freeze
  s.summary = "@mention support for your Jekyll site".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("jekyll".freeze, ["~> 3.0".freeze])
  s.add_runtime_dependency("html-pipeline".freeze, ["~> 2.3".freeze])
  s.add_runtime_dependency("activesupport".freeze, ["~> 4.0".freeze])
  s.add_development_dependency("rake".freeze, [">= 0".freeze])
  s.add_development_dependency("rdoc".freeze, [">= 0".freeze])
  s.add_development_dependency("rspec".freeze, ["~> 3.0".freeze])
end

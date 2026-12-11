# -*- encoding: utf-8 -*-
# stub: jemoji 0.8.1 ruby lib

Gem::Specification.new do |s|
  s.name = "jemoji".freeze
  s.version = "0.8.1".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.require_paths = ["lib".freeze]
  s.authors = ["GitHub, Inc.".freeze]
  s.date = "2017-09-21"
  s.email = "support@github.com".freeze
  s.homepage = "https://github.com/jekyll/jemoji".freeze
  s.licenses = ["MIT".freeze]
  s.rubygems_version = "2.6.13".freeze
  s.summary = "GitHub-flavored emoji plugin for Jekyll".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("jekyll".freeze, [">= 3.0".freeze])
  s.add_runtime_dependency("html-pipeline".freeze, ["~> 2.2".freeze])
  s.add_runtime_dependency("activesupport".freeze, ["~> 4.0".freeze, ">= 4.2.9".freeze])
  s.add_runtime_dependency("gemoji".freeze, ["~> 3.0".freeze])
  s.add_development_dependency("rake".freeze, [">= 0".freeze])
  s.add_development_dependency("rdoc".freeze, [">= 0".freeze])
  s.add_development_dependency("rspec".freeze, ["~> 3.0".freeze])
end

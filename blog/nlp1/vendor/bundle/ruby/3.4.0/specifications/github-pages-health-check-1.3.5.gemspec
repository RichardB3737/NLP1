# -*- encoding: utf-8 -*-
# stub: github-pages-health-check 1.3.5 ruby lib

Gem::Specification.new do |s|
  s.name = "github-pages-health-check".freeze
  s.version = "1.3.5".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.require_paths = ["lib".freeze]
  s.authors = ["GitHub, Inc.".freeze]
  s.date = "2017-07-17"
  s.description = "Checks your GitHub Pages site for commons DNS configuration issues.".freeze
  s.email = "support@github.com".freeze
  s.homepage = "https://github.com/github/github-pages-health-check".freeze
  s.licenses = ["MIT".freeze]
  s.required_ruby_version = Gem::Requirement.new(">= 1.9.3".freeze)
  s.rubygems_version = "2.5.1".freeze
  s.summary = "Checks your GitHub Pages site for commons DNS configuration issues".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("net-dns".freeze, ["~> 0.8".freeze])
  s.add_runtime_dependency("public_suffix".freeze, ["~> 2.0".freeze])
  s.add_runtime_dependency("typhoeus".freeze, ["~> 0.7".freeze])
  s.add_runtime_dependency("addressable".freeze, ["~> 2.3".freeze])
  s.add_runtime_dependency("octokit".freeze, ["~> 4.0".freeze])
  s.add_development_dependency("rspec".freeze, ["~> 3.0".freeze])
  s.add_development_dependency("pry".freeze, ["~> 0.10".freeze])
  s.add_development_dependency("gem-release".freeze, ["~> 0.7".freeze])
  s.add_development_dependency("webmock".freeze, ["~> 1.21".freeze])
  s.add_development_dependency("dotenv".freeze, ["~> 1.0".freeze])
  s.add_development_dependency("rubocop".freeze, ["~> 0.40".freeze])
end

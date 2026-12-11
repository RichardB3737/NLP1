# -*- encoding: utf-8 -*-
# stub: jekyll-github-metadata 2.9.3 ruby lib

Gem::Specification.new do |s|
  s.name = "jekyll-github-metadata".freeze
  s.version = "2.9.3".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.require_paths = ["lib".freeze]
  s.authors = ["Parker Moore".freeze]
  s.date = "2017-09-07"
  s.email = ["parkrmoore@gmail.com".freeze]
  s.homepage = "https://github.com/parkr/github-metadata".freeze
  s.licenses = ["MIT".freeze]
  s.rubygems_version = "2.6.11".freeze
  s.summary = "The site.github namespace".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("octokit".freeze, ["~> 4.0".freeze, "!= 4.4.0".freeze])
  s.add_runtime_dependency("jekyll".freeze, ["~> 3.1".freeze])
  s.add_development_dependency("bundler".freeze, ["~> 1.5".freeze])
  s.add_development_dependency("rake".freeze, [">= 0".freeze])
  s.add_development_dependency("netrc".freeze, [">= 0".freeze])
  s.add_development_dependency("rspec".freeze, [">= 0".freeze])
  s.add_development_dependency("rubocop".freeze, ["~> 0.37".freeze])
end

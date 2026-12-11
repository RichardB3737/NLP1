# -*- encoding: utf-8 -*-
# stub: jekyll-watch 1.5.1 ruby lib

Gem::Specification.new do |s|
  s.name = "jekyll-watch".freeze
  s.version = "1.5.1".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.require_paths = ["lib".freeze]
  s.authors = ["Parker Moore".freeze]
  s.date = "2017-12-02"
  s.email = ["parkrmoore@gmail.com".freeze]
  s.homepage = "https://github.com/jekyll/jekyll-watch".freeze
  s.licenses = ["MIT".freeze]
  s.required_ruby_version = Gem::Requirement.new(">= 2.1.0".freeze)
  s.rubygems_version = "2.7.1".freeze
  s.summary = "Rebuild your Jekyll site when a file changes with the `--watch` switch.".freeze

  s.installed_by_version = "4.1.0".freeze

  s.specification_version = 4

  s.add_runtime_dependency("listen".freeze, ["~> 3.0".freeze])
  s.add_development_dependency("bundler".freeze, ["~> 1.15".freeze])
  s.add_development_dependency("jekyll".freeze, ["~> 3.6".freeze])
  s.add_development_dependency("rake".freeze, [">= 0".freeze])
  s.add_development_dependency("rspec".freeze, ["~> 3.0".freeze])
  s.add_development_dependency("rubocop".freeze, ["~> 0.51".freeze])
end

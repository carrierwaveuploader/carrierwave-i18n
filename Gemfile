source 'https://rubygems.org'

gemspec

group :development do
  gem 'concurrent-ruby', '1.3.4' # Tests fail with 1.3.5 on Ruby 2.5
  gem 'loofah', '~> 2.24.0'
  gem 'railties'
  gem 'rubocop', require: false
  gem 'rubocop-performance', require: false
  gem 'rubocop-rake', require: false
  gem 'rubocop-rspec', require: false
end

group :test do
  gem 'i18n-spec', '~> 0.6.0'
  gem 'rspec', '~> 3.0'
end

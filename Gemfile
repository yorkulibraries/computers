source 'https://rubygems.org'

ruby '2.7.8'

gem 'rails', '~> 6.1.0'


## DATABASES
group :production do
  gem 'mysql2', '0.5.3'
end

## RAILS DEPENDENCIES
gem 'sass-rails', '~> 5.0'
gem 'uglifier', '>= 1.3.0'
gem 'coffee-rails', '~> 4.2'
gem 'globalid', '< 1.0'
gem 'jbuilder', '~> 2.0'
gem 'nokogiri', '< 1.14'
gem 'sdoc', '~> 0.4.0', group: :doc

## TWITTER BOOTSTRAP, SIMPLE_FORM & FONTAWESOME
gem "tilt", "1.4.1"
gem 'jquery-rails', "~> 4.4"
gem 'jquery-ui-rails', "4.2.0"
gem 'bootstrap-sass', '3.3.7'
gem 'simple_form', "~> 4.1"
gem "font-awesome-rails", '~> 4.7'

## TOOLS AND PLUGINS
gem 'rufus-scheduler', "3.0.9"
gem 'ipaddress', "0.8.0"
gem 'carrierwave', "1.3.2"
gem "mini_magick", "4.9.4"
gem 'remotipart', '~> 1.2'
gem 'best_in_place', '~> 3.1'


# DEPLOYMENT
gem 'capistrano', '3.8.0'
gem 'capistrano-rails', '1.2.3'
gem 'capistrano-bundler', "1.2.0"
gem 'capistrano-rbenv', "2.1.0"

group :development, :test do
  gem 'sqlite3', "~> 1.4"
  
  gem "better_errors", "2.8.0"
  gem "binding_of_caller", "0.7.2"

  ## defaults
  gem 'byebug', "~> 11.1" # Call 'byebug' anywhere in the code to stop execution and get a debugger console

  gem 'spring', "1.3.6"

  ## testing specific
  gem 'factory_girl_rails', "4.5.0"
  gem "minitest", "5.5.1"
  gem 'shoulda', "~> 4.0"
  gem 'shoulda-matchers', "~> 4.5"
  gem 'shoulda-context', "~> 2.0"
  gem 'database_cleaner', "1.2.0"
  gem 'rails-controller-testing', "~> 1.0"

  ## development helpers
  gem "faker", "~> 2.23"

  ## user sim testing
  gem "capybara", "~> 2.18"

end

group :populate do
  gem "populator", git: "https://github.com/ryanb/populator.git", require: false
end

group :live_reload do
  ## autoreload
  gem "guard-minitest", "2.4.4"
  gem 'guard-livereload', "2.4.0", require: false
  gem "rack-livereload", "0.3.16"
end

gem 'web-console', '~> 2.0', group: :development

gem 'puma', '~> 3.12'

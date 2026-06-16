require_relative 'boot'

require 'logger'
require 'rails/all'

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module PcAccess
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 5.1
    config.autoloader = :zeitwerk
    config.active_support.cache_format_version = 7.0
    config.active_support.to_time_preserves_timezone = :zone
    config.secret_key_base = if Rails.env.production?
      ENV["SECRET_KEY_BASE"]
    elsif Rails.env.test?
      "e04e90410231a25504284329a554fae60aa15dcddf4d2ae1e7b8dba8e61d0b1c65d58eb4b80f6b8a0946df7974253f187ff26ef576d72b189356b379432d4df7"
    else
      "8cfafd3708360581375c24d9d94d0507d6913e476a92bffcf059d013fc034355ccc206abcc03ec8cbc4051896f31c8a8a0905ade860c8a10f6102e0ebce350cf"
    end

    # Settings in config/environments/* take precedence over those specified here.
    # Application configuration should go into files in config/initializers
    # -- all .rb files in that directory are automatically loaded.

    # Set Time.zone default to the specified zone and make Active Record auto-convert to this zone.
    # Run "rake -D time" for a list of tasks for finding time zone names. Default is UTC.
    # config.time_zone = 'Central Time (US & Canada)'

    # The default locale is :en and all translations from config/locales/*.rb,yml are auto loaded.
    # config.i18n.load_path += Dir[Rails.root.join('my', 'locales', '*.{rb,yml}').to_s]
    # config.i18n.default_locale = :de

    config.autoload_paths << Rails.root.join('lib')
    config.eager_load_paths << Rails.root.join('lib')

    config.time_zone = 'Eastern Time (US & Canada)'

  end
end

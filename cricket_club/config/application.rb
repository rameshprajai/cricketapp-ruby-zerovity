require_relative "boot"

require "rails"
require "active_record/railtie"
require "action_controller/railtie"
require "action_view/railtie"
require "action_mailer/railtie"
require "rails/test_unit/railtie"

Bundler.require(*Rails.groups)

module CricketClub
  class Application < Rails::Application
    config.load_defaults 8.0
    config.time_zone = ENV.fetch("CLUB_TIME_ZONE", "UTC")
    config.x.club = config_for(:club)
  end
end

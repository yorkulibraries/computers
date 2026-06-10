ENV['RAILS_ENV'] ||= 'test'
require File.expand_path('../../config/environment', __FILE__)
require 'rails/test_help'

class ActionController::TestResponse
  def recycle!
    remove_instance_variable(:@mon_mutex) if instance_variable_defined?(:@mon_mutex)
    remove_instance_variable(:@mon_mutex_owner_object_id) if instance_variable_defined?(:@mon_mutex_owner_object_id)
    initialize
  end
end

class ActiveSupport::TestCase
  # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
  #fixtures :all

  # Add more helper methods to be used by all tests here...
  # include ActionDispatch::TestProcess
  include FactoryGirl::Syntax::Methods
end

class ActionController::TestCase

  def log_user_in(user)
    session[:user_id] = user.id
  end

  def xhr_get(action, parameters = nil, session = nil, flash = nil)
    xhr_request(:get, action, parameters, session, flash)
  end

  def xhr_post(action, parameters = nil, session = nil, flash = nil)
    xhr_request(:post, action, parameters, session, flash)
  end

  def xhr_request(method, action, parameters = nil, session = nil, flash = nil)
    if Rails::VERSION::MAJOR >= 5
      public_send(method, action, params: parameters || {}, session: session || {}, flash: flash || {}, xhr: true)
    else
      xhr method, action, parameters, session, flash
    end
  end

end

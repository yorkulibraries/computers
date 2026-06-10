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

end

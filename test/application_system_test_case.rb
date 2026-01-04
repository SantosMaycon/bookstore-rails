require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  # Usa Rack::Test que não precisa de browser - ideal para Docker
  driven_by :rack_test
end

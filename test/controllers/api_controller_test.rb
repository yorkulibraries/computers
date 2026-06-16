require 'test_helper'

class ApiControllerTest < ActionController::TestCase
  should "render public location view with display params" do
    area = create(:area)

    get :by_location, params: {
      id: area.location.id,
      h1_size: "24px",
      h1_color: "333",
      use_cards: "true",
      expand: "true"
    }

    assert_response :success
    assert_includes @response.body, area.location.name
    assert_includes @response.body, area.floor.name
  end
end

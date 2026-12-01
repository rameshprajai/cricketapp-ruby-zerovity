require "test_helper"

class SignupFlowTest < ActionDispatch::IntegrationTest
  def details(extra = {})
    { first_name: "Asha", last_name: "Rao", email: "asha@example.com", date_of_birth: "1995-04-02" }.merge(extra)
  end

  test "sign up, activate, then sign in" do
    assert_difference -> { User.count } => 1, -> { ActionMailer::Base.deliveries.size } => 1 do
      post signup_path, params: { user: details }
    end
    link = ActionMailer::Base.deliveries.last.body.decoded[%r{/password/(\S+)}, 1]
    assert link
    token = URI.decode_uri_component(link)

    patch password_setup_path(token), params: { user: { password: "a-long-password", password_confirmation: "a-long-password" } }
    assert_redirected_to signin_path

    post signin_path, params: { email: "ASHA@example.com", password: "a-long-password" }
    assert_redirected_to account_path

    get password_setup_path(token)
    assert_redirected_to new_password_link_path, "a used link must stop working"
  end

  test "admin cannot be set from the sign up form" do
    post signup_path, params: { user: details(admin: true) }
    assert_not User.find_by!(email: "asha@example.com").admin?
  end

  test "under 18s cannot sign up" do
    assert_no_difference -> { User.count } do
      post signup_path, params: { user: details(date_of_birth: 10.years.ago.to_date.to_s) }
    end
    assert_response :unprocessable_entity
  end

  test "admin area is hidden from visitors" do
    get admin_root_path
    assert_response :not_found
  end

  test "public pages load" do
    [root_path, about_path, fixtures_path, results_path, teams_path, news_index_path, signup_path, signin_path].each do |path|
      get path
      assert_response :success, path
    end
  end
end

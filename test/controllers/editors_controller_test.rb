require "test_helper"

class EditorsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @editor = editors(:one)
  end

  test "should get index" do
    get editors_url, as: :json
    assert_response :success
  end

  test "should create editor" do
    assert_difference("Editor.count") do
      post editors_url, params: { editor: { email: @editor.email, name: @editor.name } }, as: :json
    end

    assert_response :created
  end

  test "should show editor" do
    get editor_url(@editor), as: :json
    assert_response :success
  end

  test "should update editor" do
    patch editor_url(@editor), params: { editor: { email: @editor.email, name: @editor.name } }, as: :json
    assert_response :success
  end

  test "should destroy editor" do
    assert_difference("Editor.count", -1) do
      delete editor_url(@editor), as: :json
    end

    assert_response :no_content
  end
end

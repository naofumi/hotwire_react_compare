require "application_system_test_case"

class ReactPostsTest < ApplicationSystemTestCase
  setup do
    @post = posts(:one)
  end

  test "visiting the React posts list and opening a post" do
    visit "/react"

    assert_selector "h1", text: "PostsIndex"
    assert_text "Doraemon goes home"

    within("#posts") do
      find("a[href='/react/posts/#{@post.id}']").click
    end

    assert_selector "h1", text: "PostShow"
    assert_text "This is a story about Doraemon going home."
  end
end

require "application_system_test_case"

class AuthorsTest < ApplicationSystemTestCase
  setup do
    @author = authors(:doraemon)
  end

  test "visiting the index" do
    visit authors_url
    assert_selector "h1", text: "Authors"
  end

  test "should create author" do
    visit new_author_url

    fill_in "Email", with: @author.email
    fill_in "Name", with: @author.name
    click_on "Create Author"

    assert_text "Author was successfully created"
    click_on "Back to authors"
  end

  test "should update Author" do
    visit edit_author_url(@author)

    fill_in "Email", with: @author.email
    fill_in "Name", with: @author.name
    click_on "Update Author"

    assert_text "Author was successfully updated"
    click_on "Back to authors"
  end

  test "should destroy Author" do
    author = Author.create!(name: "Standalone author", email: "standalone@example.com")
    visit author_url(author)
    click_on "Destroy this author", match: :first

    assert_text "Author was successfully destroyed"
  end
end

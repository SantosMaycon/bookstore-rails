require "application_system_test_case"

class UsersTest < ApplicationSystemTestCase
  setup do
    @person = people(:admin)
  end

  test "cant login" do
    visit new_session_url
    assert_selector 'h1', text: 'Authentication'
    fill_in 'Email', with: @person.email
    fill_in 'Senha', with: 'wrongpassword'
    click_button 'Authenticate'
    # Verifica que foi redirecionado de volta para login
    assert_selector 'h1', text: 'Authentication'
  end

  test "login" do
    visit new_session_url
    assert_selector 'h1', text: 'Authentication'
    fill_in 'Email', with: @person.email
    fill_in 'Senha', with: 'secret'
    click_button 'Authenticate'
    assert_selector 'p#notice', text: "Hello, #{@person.name}!"
  end
end
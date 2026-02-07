require 'test_helper'

class SessionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @person = people(:admin)
  end

  test 'should have a login form' do
    get new_session_url
    assert_response :success
    assert_select 'form[action=?]', sessions_path do
      assert_select 'input[type=text][name=\'email\']'
      assert_select 'input[type=password][name=\'senha\']'
      assert_select 'input[type=submit]'
    end
  end

  test 'should not login with wrong password' do
    post sessions_url, params: { email: @person.email, senha: 'nananinanao' }
    assert_nil session[:id]
    assert_redirected_to new_session_url
  end

  test 'should login' do
    post sessions_url, params: { email: @person.email, senha: 'secret' }
    assert_equal @person.id, session[:id]
    assert_equal @person.name, session[:name]
    assert_equal @person.admin, session[:admin]
    assert_equal "Hello, #{@person.name}!", flash[:notice]
    assert_redirected_to people_path
  end

  test 'should logout' do
    delete session_url(@person)
    assert_nil session[:id]
    assert_nil session[:name]
    assert_nil session[:admin]
    assert_redirected_to new_session_url
  end

  test 'should have a login url' do
    assert_recognizes({ controller: 'sessions', action: 'new' }, 'authentication')
  end

  test 'should have a logout url' do
    assert_recognizes({ controller: 'sessions', action: 'destroy' }, { path: 'logout', method: :delete })
  end
end

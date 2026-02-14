require 'test_helper'

class PeopleControllerTest < ActionDispatch::IntegrationTest
  setup do
    @person = people(:admin)
  end

  test "should get index" do
    get people_url
    assert_response :success
  end

  test "should get new" do
    get new_person_url
    assert_response :success
  end

  test "should create person" do
    assert_difference('Person.count') do
      post people_url, params: { person: { admin: @person.admin, born_at: @person.born_at, email: "test@example.com", name:  @person.name, password: "password123", password_confirmation: "password123" } }
    end

    assert_redirected_to person_url(Person.unscoped.last)
  end

  test "should show person" do
    get person_url(@person)
    assert_response :success
  end

  test "should get edit" do
    get edit_person_url(@person)
    assert_response :success
  end

  test "should update person without changing password" do
    old_digest = @person.password_digest
    patch person_url(@person), params: { person: { admin: @person.admin, born_at: @person.born_at, email: @person.email, name: @person.name } }

    assert_redirected_to person_url(@person)
    @person.reload
    assert_equal old_digest, @person.password_digest
  end

  test "should update person changing password" do
    old_digest = @person.password_digest
    patch person_url(@person), params: { person: { admin: @person.admin, born_at: @person.born_at, email: @person.email, name: @person.name, password: "newpassword" } }

    assert_redirected_to person_url(@person)
    @person.reload
    assert_not_equal old_digest, @person.password_digest
  end

  test "should destroy person" do
    assert_difference('Person.count', -1) do
      delete person_url(@person)
    end

    assert_redirected_to people_url
  end


  test "should authenticate with valid password" do
    assert @person.authenticate('secret')
  end

  test "should not authenticate with invalid password" do
    assert_not @person.authenticate('wrongpassword')
  end


  test "should have an admins route" do
    assert_recognizes({ controller: 'people', action: 'admins' }, path: "/people/admins")
  end

  test "should list all the admins" do
    get admins_people_url
    assert_response :success
    assert_select 'table' do
      assert_select 'tbody' do
        assert_select 'tr', Person.where(admin: true).count
      end
    end
  end


  test "should have a changed route" do
    assert_recognizes({ controller: 'people', action: 'changed', id: @person.id.to_s }, 
                  path: "/people/#{@person.id}/changed")
  end

  test "should show info about when a person has changed" do
    get changed_person_url(@person.id)
    assert_response :success
    assert_select 'p#name', text: "Name: #{@person.name}"
    assert_select 'p#created', text: "Created at: #{I18n.localize(@person.created_at)}"
    assert_select 'p#updated', text: "Updated at: #{I18n.localize(@person.updated_at)}"
  end
end

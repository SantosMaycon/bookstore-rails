require 'test_helper'

class PersonTest < ActiveSupport::TestCase
 setup do
  @person = people(:admin)
 end

  test "should be valid without changes" do
    assert @person.valid?
  end

  test "shouldn't be valid without name" do
    @person.name = ' '
    assert !@person.valid?
  end

  test "shouldn't have name longer than 50 characters" do
    @person.name = '*' * 51
    assert !@person.valid?
  end

  test "could have a empty email" do
    @person.email = ''
    assert @person.valid?
  end

  test "shouldn't have invalid email" do
    @person.email = 'foor@bar'
    assert !@person.valid?
  end

  test "shouldn't have duplicate email" do
    duplicate_person = @person.dup
    @person.save
    assert !duplicate_person.valid?
  end

  test "shouldn't the born date be less than 16 years ago" do
    @person.born_at = Date.current - 15.years
    assert !@person.valid?
  end

  test "born date could be greater than 16 years ago" do
    @person.born_at = Date.current - 17.years
    assert @person.valid?
  end

  test "should be email saved in lowercase" do
    email = "TAQ@EXAMPLE.COM"
    @person.email = email
    @person.save
    assert_equal email.downcase, @person.reload.email
  end


  test "should have the method auth that use email and password to authenticate" do
    assert_respond_to Person, :auth
  end

  test "should authenticate with valid email and password" do
    assert_not_nil Person.auth(@person.email, 'secret')
  end

  test "should not authenticate with invalid email" do
    assert_nil Person.auth(@person.email, 'wrongpassword')
  end

  test "should have admins scope that return only admin users" do
    admins = Person.admins
    assert admins.all? { |person| person.admin? }
  end

  test "should have a scope that return users by domain" do
    assert_respond_to Person, :by_domain
    assert_equal 1, Person.by_domain('exemplo.com').size
  end

  test "should have a scope that return users by alfabetic order" do
    people = Person.all
    assert people.first.name < people.last.name, "#{people.last.name} should be after #{people.first.name}"
  end
end
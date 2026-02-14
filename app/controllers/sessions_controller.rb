class SessionsController < ApplicationController
  def new
  end

  def create
    person = Person.auth(params[:email], params[:senha])
    raise NothAuthenticated if !person

    if !person
      redirect_to new_session_url
      return
    end

    session[:id] = person.id
    session[:name] = person.name
    session[:admin] = person.admin

    flash[:notice] = "Hello, #{person.name}!"
    redirect_to people_path, notice: "Hello, #{person.name}!"
  end

  def destroy
    session[:id] = nil
    session[:name] = nil
    session[:admin] = nil

    redirect_to new_session_url
  end
end

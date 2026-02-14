class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception

  NothAuthenticated = Class.new(StandardError)

  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  rescue_from NothAuthenticated, with: :not_authenticated

  def record_not_found
    flash[:alert] = "Record not found."
    redirect_to action: :index
  end

  def not_authenticated
    flash[:alert] = "You need to login to access this page."
    redirect_to new_session_url
  end
end

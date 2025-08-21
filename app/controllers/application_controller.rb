class ApplicationController < ActionController::Base
  include Pundit

  before_action :current_user

  private

  def current_user
    User.first
  end
end

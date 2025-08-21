class UsersController < ApplicationController
  def index
    authorize User

    if current_user.role.name == "Admin"
      @users = User.includes(:job_applications)
    else
      @users = User.includes(:job_applications).where(id: current_user.id)
    end

    render :index, formats: :json
  end
end

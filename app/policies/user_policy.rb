class UserPolicy < ApplicationPolicy
  def index?
    user.role.name.in?(%w[Admin Candidate])
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      if user.role.name == "Admin"
        scope.all
      else
        scope.where(id: user.id)
      end
    end
  end
end

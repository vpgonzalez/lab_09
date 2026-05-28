class VetPolicy < ApplicationPolicy
  class Scope < ApplicationPolicy::Scope
    def resolve
      if user.admin? || user.vet? || user.owner?
        scope.all
      else
        scope.none
      end
    end
  end

  def show?
    user.admin? || user.vet? || user.owner?
  end

  def create?
    user.admin?
  end

  def new?
    create?
  end

  def update?
    return true if user.admin?

    user.vet? && record.user_id == user.id
  end

  def edit?
    update?
  end

  def destroy?
    user.admin?
  end
end
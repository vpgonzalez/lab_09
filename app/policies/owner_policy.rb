class OwnerPolicy < ApplicationPolicy
  class Scope < ApplicationPolicy::Scope
    def resolve
      if user.admin? || user.vet?
        scope.all
      elsif user.owner?
        scope.where(user_id: user.id)
      else
        scope.none
      end
    end
  end

  def show?
    return true if user.admin? || user.vet?
    user.owner? && record.user_id == user.id
  end

  def create?
    user.admin?
  end

  def new?
    create?
  end

  def update?
    return true if user.admin?
    user.owner? && record.user_id == user.id
  end

  def edit?
    update?
  end

  def destroy?
    user.admin?
  end

  def permitted_attributes
    [:first_name, :last_name, :email, :phone, :address]
  end
end
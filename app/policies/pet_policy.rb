class PetPolicy < ApplicationPolicy
  class Scope < ApplicationPolicy::Scope
    def resolve
      if user.admin? || user.vet?
        scope.all
      elsif user.owner?
        scope.joins(:owner).where(owners: { user_id: user.id })
      else
        scope.none
      end
    end
  end

  def show?
    return true if user.admin? || user.vet?

    user.owner? && record.owner.user_id == user.id
  end

  def create?
    user.admin? || user.owner?
  end

  def new?
    create?
  end

  def update?
    return true if user.admin?

    user.owner? && record.owner.user_id == user.id
  end

  def edit?
    update?
  end

  def destroy?
    update?
  end

  def permitted_attributes
    if user.admin?
      [:name, :species, :breed, :date_of_birth, :weight, :owner_id, :photo]
    else
      [:name, :species, :breed, :date_of_birth, :weight, :photo]
    end
  end
end
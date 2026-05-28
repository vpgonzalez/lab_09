class AppointmentPolicy < ApplicationPolicy
  class Scope < ApplicationPolicy::Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.vet?
        scope.where(vet_id: user.vet.id)
      elsif user.owner?
        scope.joins(:pet).where(pets: { owner_id: user.owner.id })
      else
        scope.none
      end
    end
  end

  def show?
    return true if user.admin?

    if user.vet?
      record.vet.user_id == user.id
    elsif user.owner?
      record.pet.owner.user_id == user.id
    else
      false
    end
  end

  def create?
    user.admin? || user.vet? || user.owner?
  end

  def new?
    create?
  end

  def update?
    return true if user.admin?

    if user.vet?
      record.vet.user_id == user.id
    elsif user.owner?
      record.pet.owner.user_id == user.id
    else
      false
    end
  end

  def edit?
    update?
  end

  def destroy?
    update?
  end

  def permitted_attributes
    if user.admin?
      [:date, :reason, :status, :pet_id, :vet_id]
    elsif user.vet?
      [:date, :reason, :status]
    elsif user.owner?
      [:date, :reason, :status, :pet_id, :vet_id]
    else
      []
    end
  end
end
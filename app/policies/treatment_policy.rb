class TreatmentPolicy < ApplicationPolicy
  def create?
    return true if user.admin?

    user.vet? && record.appointment.vet.user_id == user.id
  end

  def new?
    create?
  end

  def update?
    return true if user.admin?

    user.vet? && record.appointment.vet.user_id == user.id
  end

  def edit?
    update?
  end

  def destroy?
    update?
  end
end
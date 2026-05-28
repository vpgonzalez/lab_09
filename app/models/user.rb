class User < ApplicationRecord
  devise :database_authenticatable,
         :recoverable,
         :rememberable,
         :validatable

  enum :role, {
    owner: 0,
    vet: 1,
    admin: 2
  }

  has_one :owner, dependent: :destroy
  has_one :vet, dependent: :destroy

  def full_name
    "#{first_name} #{last_name}"
  end
end



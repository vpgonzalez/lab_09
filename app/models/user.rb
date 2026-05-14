class User < ApplicationRecord
  devise :database_authenticatable,
         :registerable,
         :recoverable,
         :rememberable,
         :validatable

  enum :role, {
    owner: 0,
    vet: 1,
    admin: 2
  }

  def full_name
    "#{first_name} #{last_name}"
  end
end

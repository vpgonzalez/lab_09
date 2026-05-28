class Vet < ApplicationRecord
    has_many :appointments, dependent: :destroy

    belongs_to :user, optional: true

    validates :first_name, presence: true
    validates :last_name, presence: true
    validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }

    validates :phone, presence: true
    validates :specialization, presence: true
    
    before_save :normalize_email

    def full_name
        "#{first_name} #{last_name}"
    end

    private

    def normalize_email
        self.email = email.to_s.strip.downcase
    end
end

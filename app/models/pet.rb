class Pet < ApplicationRecord
  SPECIES = %w[dog cat rabbit ferret bird reptile other].freeze

  belongs_to :owner
  has_many :appointments, dependent: :destroy
  has_one_attached :photo

  validates :name, presence: true
  validates :species, presence: true, inclusion: { in: SPECIES }
  validates :date_of_birth, presence: true
  validates :weight, presence: true, numericality: { greater_than: 0 }
  validates :owner, presence: true
  validate :date_of_birth_cannot_be_in_the_future
  validate :acceptable_photo
  validates :breed, presence: true

  private

  def date_of_birth_cannot_be_in_the_future
    return if date_of_birth.blank?

    errors.add(:date_of_birth, "cannot be in the future") if date_of_birth > Date.current
  end

  def acceptable_photo
    return unless photo.attached?

    unless photo.content_type.in?(%w[image/jpeg image/png image/webp])
      errors.add(:photo, "must be a JPEG, PGN or WebP")
    end
    
    if photo.byte_size > 5.megabytes
      errors.add(:photo, "must be smaller the 5 MB")

    end
  end
end



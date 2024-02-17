class Apartment < ApplicationRecord
  has_many :residents, class_name: "User"
  belongs_to :neighborhood
  belongs_to :city
  validates :street_address, presence: true
  validates :bedrooms, numericality: { greater_than_or_equal_to: 1, only_integer: true }
  validates :rent, numericality: { greater_than: 100 }
  def remaining_bedrooms
    bedrooms - residents.count
  end
  def unoccupied?
    residents.empty?
  end

  def current_resident?(user)
    residents.include?(user)
  end
end

class Apartment < ApplicationRecord
  belongs_to :neighborhood
  belongs_to :city
  has_many :residents, class_name: "User"

  validates :street_address, presence: true
  validates :rent, presence: true, 
                      numericality: { greater_than_or_equal_to: 100 }
  validates :bedrooms, presence: true, 
                      numericality: { greater_than_or_equal_to: 1 }

  def remaining_bedrooms
    bedrooms - residents.count
  end

  def unoccupied?
    residents.count == 0
  end

  def current_resident?(user)
    residents.include?(user)
  end
end

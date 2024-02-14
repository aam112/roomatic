class Apartment < ApplicationRecord
  belongs_to :neighborhood
  belongs_to :city
  validates :street_address, presence: true
  validates :bedrooms, numericality: { greater_than_or_equal_to: 1, only_integer: true }
  validates :rent, numericality: { greater_than: 100 }
end

class Apartment < ApplicationRecord
  has_many :residents, class_name: "User"
  has_many :apartment_requests, dependent: :destroy
  has_many :applicants, through: :apartment_requests, source: :applicant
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
  
  def request(user)
    apartment_requests.find_by(user: user)
  end
  
  def requested?(user)
    apartment_requests.exists?(user_id: user.id)
  end

  def request_pending?(user)
    request(user)&.pending?
  end
  def vacant_bedrooms?
    remaining_bedrooms > 0
  end
end

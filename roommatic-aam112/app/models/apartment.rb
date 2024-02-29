class Apartment < ApplicationRecord
  has_many :residents, class_name: "User"
  has_many :apartment_requests, dependent: :destroy
  has_many :applicants, through: :apartment_requests, source: :user
  belongs_to :neighborhood
  belongs_to :city

  validates :street_address, presence: true
  validates :bedrooms, numericality: { greater_than_or_equal_to: 1, only_integer: true }
  validates :rent, numericality: { greater_than: 100 }

  def current_resident?(user)
    residents.include?(user)
  end

  
  def remaining_bedrooms
    bedrooms - residents.count
  end

  def vacant_bedrooms?
    remaining_bedrooms > 0
  end

  def request(user)
    apartment_requests.find_by(applicant: user)
  end

  def requested?(user)
    request(user).present?
  end

  def request_pending?(user)
    request(user)&.status == 'pending'
  end

  def unoccupied?
    residents.empty?
  end
end

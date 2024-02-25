class User < ApplicationRecord
  has_secure_password
  has_one :profile, dependent: :destroy
  belongs_to :apartment, optional: true
  has_many :apartment_requests, dependent: :destroy
  has_many :applied_apartments, through: :apartment_requests, source: :apartment



  after_create :create_profile

  private

  def create_profile
    if email.present?
      name = email.split("@").first
      build_profile(name: name).save
    end
  end

end

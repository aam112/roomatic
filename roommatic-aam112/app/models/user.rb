class User < ApplicationRecord
  has_secure_password
  has_one :profile, dependent: :destroy
  belongs_to :apartment, optional: true

  after_create :create_profile

  private

  def create_profile
    if email.present?
      name = email.split("@").first
      build_profile(name: name).save
    end
  end

end

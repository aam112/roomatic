class ApartmentRequest < ApplicationRecord
  belongs_to :apartment
  belongs_to :user

  enum status: [:pending, :accepted, :rejected, :superseded]
end

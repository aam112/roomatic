class Apartment < ApplicationRecord
  belongs_to :neighborhood
  belongs_to :city
end

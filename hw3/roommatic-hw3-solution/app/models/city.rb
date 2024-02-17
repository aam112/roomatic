class City < ApplicationRecord
  has_many :neighborhoods
  has_many :apartments
end

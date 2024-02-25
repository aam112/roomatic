class Apartment
  attr_accessor :id, :street_address, :city, :bedrooms, :rent, :description
  
  def initialize(id = nil, street_address = nil, city = nil, bedrooms = 1, rent = 0, description = nil)
    @id = id
    @street_address = street_address
    @city = city
    @bedrooms = bedrooms
    @rent = rent
    @description = description
  end

  @@all_apartments = [
    Apartment.new(1, "171 Suffolk St #7F", "New York", 3, 9000, "Right off Houston St"),
    Apartment.new(2, "265 Paddington Street #4", "London", 2, 5000, "Georgian Duplex"),
    Apartment.new(3, "Chaoyang Park", "Beijing", 2, 5400, "Plenty of natural light"),
  ]

  @@all_cities = [
    "New York",
    "London",
    "Beijing"
  ]

  def self.all_cities
    @@all_cities
  end

  def self.all
    @@all_apartments
  end

  def self.all=(new_value)
    @@all_apartments = new_value
  end

  def self.find(id)
    Apartment.all.filter { |apartment| apartment.id == id.to_i } .first
  end

  def self.create(attrs)
    # getting new_id this way is a little hacky ... you should never reuse an id, even if you delete it.
    # you might instead track last used id as a class variable
    new_id = Apartment.all.map(&:id).max() + 1 
    new_apartment = Apartment.new(new_id, attrs[:street_address], attrs[:city], attrs[:bedrooms], attrs[:rent], attrs[:description])
    Apartment.all << new_apartment
    new_apartment
  end

  def update(attrs)
    self.street_address = attrs[:street_address]
    self.city = attrs[:city]
    self.bedrooms = attrs[:bedrooms]
    self.rent = attrs[:rent]
    self.description = attrs[:description]
    self
  end

  def delete
    Apartment.all = Apartment.all.filter { |apartment| apartment.id != self.id }
    self
  end
end
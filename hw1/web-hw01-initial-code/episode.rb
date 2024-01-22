class Episode

  attr_accessor :id, :drama_id, :name, :number

  def initialize(id, drama_id, name, number)
    @id = id
    @drama_id = drama_id
    @name = name
    @number = number
  end


  @@database = 
     [
       Episode.new(1, 4,"Pilot", 1),
       Episode.new(2, 4, "...Gotten Drunk With the Popular Kids", 3),
       Episode.new(3, 1, "The Big Bang", 1),
       Episode.new(4, 1, "Go for Broke", 3),
       Episode.new(5, 1, "Streets on Lock", 2)
     ]

  
   def self.all
     @@database
   end
  
   def self.episodes_for_drama(drama_id)
    # Your code here
    @@database.select { |episode| episode.drama_id == drama_id }
    end


end

class Drama

  attr_accessor :id, :name, :language, :seasons

  def initialize(id, name, language, seasons)
    @id = id
    @name = name
    @language = language
    @seasons = seasons
  end

  @@database =
    [
      Drama.new(1, "Atlanta", "English", 4), 
      Drama.new(2, "At a Distance, Spring Is Green", "Korean", 1),
      Drama.new(3, "Love O2O", "Mandarin", 1),
      Drama.new(4, "Never Have I Ever", "English", 4),
      Drama.new(5, "Outer Banks", "English", 3),
      Drama.new(6, "Suits", "English", 11)
    ]

  def self.all
    @@database
  end

  def self.filtered_list(language)
    if language == nil
      Drama.all
    else
      Drama.all.filter { |drama| drama.language.downcase == language.downcase }
    end
  end

  def self.find(id)
    Drama.all.filter { |drama| drama.id == id }.first
  end

end
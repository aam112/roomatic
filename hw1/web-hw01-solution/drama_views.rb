class DramaViews

  def self.drama_index(dramas)
    html = "<h2>Dramas</h2><ul>"
    dramas.each { |d| html << "<li><a href='/dramas/#{d.id}'>#{d.name}</a></li>" }
    html << "</ul>"
  end

  def self.drama_show(drama, episodes)
    html = "<h2>#{drama.name}</h2><h3>Episodes</h3><ul>"
    episodes.each { |e| html << "<li>#{e.name}</li>" }
    if episodes.count == 0
      html << "<li>Sorry, no episodes in the database</li>"
    end
    html << "</ul>"
    html << "<a href='/dramas'>Back to Dramas</a>"
  end
  
  def self.home
    """
      <h2>DramaCritic Home</h2>
      <p>Some compelling, attractive content will go here!</p>
    """
  end

  def self.error_404
    "Resource not found!"
  end

end

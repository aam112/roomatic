class DramaViews

  def self.drama_index(dramas)
    html = "<h2>Dramas</h2><ul>"
    dramas.each do |drama|
    link = "/dramas/#{drama.id}"
    html << "<li><a href='#{link}'>#{drama.name}</a></li>"
    end
    html << "</ul>"
  end

  def self.drama_show(drama, episodes)
    # Your code here
    html = "<h2>#{drama.name}</h2>"
    
    if episodes.empty?
      html << "<p>Sorry, no episodes in the database</p>"
    else
      html << "<ul>"
      episodes.each do |episode|
        html << "<li>Episode #{episode.number}: #{episode.name}</li>"
      end
      html << "</ul>"
    end

    html << "<a href='/dramas'>Back to Dramas</a>"
    html
    "<p>This page should be displaying an individual drama and its episodes!</p>"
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

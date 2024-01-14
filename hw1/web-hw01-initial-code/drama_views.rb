class DramaViews

  def self.drama_index(dramas)
    # Your code here
    "<p>This page should be displaying a list of dramas!</p>"
  end

  def self.drama_show(drama, episodes)
    # Your code here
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

class DramaResponse

  attr_accessor :request, :url_parser

  def initialize(request, url_parser)
    @request = request
    @url_parser = url_parser
  end

  def response_body
    response = """
      <h1>DramaCritic</h1>
      <a href='/home'>Home</a>
      <a href='/dramas'>Drama Index</a>
          #{page_text}
    """
    return response
  end

  def page_text
    if url_parser.home_path?
      DramaViews.home
    elsif url_parser.dramas_path?
      filtered_dramas = Drama.filtered_list(request.params['language'])
      DramaViews.drama_index(filtered_dramas)
    elsif url_parser.drama_path?
      # Your code here
      drama_id = url_parser.drama_id.to_i
      drama = Drama.find(drama_id)
      if drama
        episodes = Episode.episodes_for_drama(drama_id).sort_by(&:number)
        return DramaViews.drama_show(drama, episodes)
      else
        return DramaViews.error_404
      end
    else
      DramaViews.error_404
    end
  end

end
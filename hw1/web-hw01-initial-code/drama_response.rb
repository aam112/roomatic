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
      drama = Drama.find(url_parser.drama_id.to_i)
      episodes = Episode.episodes_for_drama(url_parser.drama_id.to_i).sort_by(&:number)
      return DramaViews.drama_show(drama, episodes)
    else
      DramaViews.error_404
    end
  end

end
class UrlParser

  def initialize(request)
    @request = request
  end

  def home_path?
    @request.path == ("/") ||  @request.path == ("/home")
  end

  def dramas_path?
    @request.path == "/dramas" ||  @request.path == ("/dramas/")
  end

  def drama_path?
    /\/dramas\/\d/.match(@request.path)
  end

  def drama_id 
    @request.path.split("/").last.to_i
  end

end

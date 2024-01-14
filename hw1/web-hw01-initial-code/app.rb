require 'rack'

class App
  def self.call(env)
    request = Rack::Request.new env
    if request.get?
      handle_get(request)
    else 
      method_not_allowed(request.request_method)
    end
  end

  def self.method_not_allowed(method)
    [405, {}, ["Method not allowed: #{method}"]]
  end

  def self.handle_get(request)
    # You will create an instance of UrlParser here and then provide it to the DramaResponse object below
    response_body = DramaResponse.new(request).response_body
    page_response = "<html><body>#{response_body}</body></html>"
    status  = 200
    headers = { "Content-Type" => "text/html" }
    [status, headers, [page_response]]
  end
end


require 'rack/unreloader'
Unreloader = Rack::Unreloader.new{App}
Unreloader.require './app.rb'
Unreloader.require './drama_response.rb'
Unreloader.require './drama.rb'
Unreloader.require './episode.rb'
Unreloader.require './drama_views.rb'
Unreloader.require './url_parser.rb'

run Unreloader

# require './app'

# run App
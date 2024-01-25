# A config.ru file is necessary when building Rack-based applications and using rackup/shotgun to start the application server (the ru stands for rackup).
# config.ru is first responsible for loading our application environment, code, and libraries.
# Once all our code is loaded, config.ru then specifies which controllers to load as part of our application using run or use.
# There is additional complexity here because we have special classes to automatically reload our code when it is changed without having to restart the server

use Rack::MethodOverride # allows for hidden methods patch and delete

require './app.rb'
require './app/controllers/apartments_controller.rb'
require './app/models/apartment.rb'

use ApartmentsController
run ApplicationController

# To run,
# rackup -p 1234
# then direct your browser to http://localhost:1234
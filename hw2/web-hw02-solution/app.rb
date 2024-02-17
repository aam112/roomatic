require 'sinatra'
require 'sinatra/reloader'

class ApplicationController < Sinatra::Base
  configure :development do
    register Sinatra::Reloader
  end

  set :views, settings.root + "/app/views/"

  get '/' do
    erb "Hello Homework 2! Time to start building out some <a href='/apartments'>apartments</a>."
  end

end


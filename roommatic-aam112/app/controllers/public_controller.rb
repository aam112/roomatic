# app/controllers/public_controller.rb
class PublicController < ApplicationController
    skip_before_action :authorize
  end
  
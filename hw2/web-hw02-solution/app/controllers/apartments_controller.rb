class ApartmentsController < ApplicationController
  
  #INDEX
  get '/apartments' do
    @apartments = Apartment.all
    erb :'apartments/index'
  end

  # THIS HAS TO GO BEFORE SHOW
  # From docs: "Routes are matched in the order they are defined. The first route that matches the request is invoked."
  #NEW
  get '/apartments/new' do
    @apartment = Apartment.new
    erb :'apartments/new'
  end

  #CREATE
  post '/apartments' do
    new_apartment = Apartment.create(params[:apartment])
    redirect "/apartments/#{new_apartment.id}"
  end

  #SHOW
  get '/apartments/:id' do
    @apartment = Apartment.find(params[:id].to_i)
    erb :'apartments/show'
  end

  #EDIT
  get '/apartments/:id/edit' do
    @apartment = Apartment.find(params[:id].to_i)
    erb :'apartments/edit'
  end

  #UPDATE
  patch '/apartments/:id' do
    @apartment = Apartment.find(params[:id].to_i)
    @apartment.update(params[:apartment])
    redirect "/apartments/#{@apartment.id}"
  end

#DELETE
  delete '/apartments/:id' do
    @drama = Apartment.find(params[:id].to_i)
    @drama.delete
    redirect "/apartments"
  end

end
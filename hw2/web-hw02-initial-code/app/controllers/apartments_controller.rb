class ApartmentsController < ApplicationController
#NEW
get '/apartments/new' do
  @apartmenta = Apartment.new()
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

#INDEX
get '/apartments' do
  @apartment = Apartment.filtered_list(params[:language])
  erb :'apartments/index'
end

#EDIT
get '/apartments/:id/edit' do
  @apartment = Apartment.find(params[:id].to_i)
  erb :'apartments/edit'
end

#UPDATE
patch '/dramas/:id' do
  @apartment = Apartment.find(params[:id].to_i)
  @apartment.update(params[:apartment])
  redirect "/apartments/#{@apartment.id}"
end

#DELETE
delete '/apartments/:id' do
  @apartment = Apartment.find(params[:id].to_i)
  @apartment.delete
  redirect "/apartments"
  end
end
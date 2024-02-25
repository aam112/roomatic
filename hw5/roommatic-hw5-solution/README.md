# README

This README would normally document whatever steps are necessary to get the
application up and running.

* Migrations used for TAs to reference

The apartment scaffold command is:
rails g scaffold Apartment street_address:string bedrooms:integer rent:decimal notes:text neighborhood:references city:references

The profile scaffold command is:
rails g scaffold Profile name:string biography:text cleanliness:integer user:references
rails g migration AddApartmentToUser
rails g model ApartmentRequest apartment:references user:references status:integer

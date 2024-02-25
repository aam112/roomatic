class ApartmentRequestsController < ApplicationController
    before_action :set_apartment
    before_action :set_apartment_request, only: [:destroy]
  
    def update
      if params[:status] == "approved"
        @apartment_request.approve
      elsif params[:status] == "denied"
        @apartment_request.deny
      else
        @apartment_request.update(status: params[:status])
      end
      redirect_to apartment_url(@apartment_request.apartment)
    end
    # POST /apartments/:apartment_id/apartment_requests
    def create
      @apartment_request = @apartment.apartment_requests.build(user: current_user, status: 'pending')
  
      if @apartment_request.save
        redirect_to @apartment, notice: 'Your request has been submitted and is pending.'
      else
        redirect_to @apartment, alert: 'There was a problem submitting your request.'
      end
    end
  
    # DELETE /apartments/:apartment_id/apartment_requests/:id
    def destroy
      @apartment_request.destroy
      redirect_to @apartment, notice: 'Your request has been canceled.'
    end
  
    private
  
    def set_apartment
      @apartment = Apartment.find(params[:apartment_id])
    end
  
    def set_apartment_request
      @apartment_request = @apartment.apartment_requests.find(params[:id])
    end
  end
  
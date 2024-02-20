class ApartmentRequestsController < ApplicationController
  before_action :set_apartment
  before_action :set_apartment_request, only: %i[ update destroy ]

  def create
    @apartment_request = ApartmentRequest.new(apartment: @apartment, user: current_user, status: :pending)

    respond_to do |format|
      if @apartment_request.save
        format.html { redirect_to apartment_url(@apartment), notice: "Apartment request was successfully created." }
      else
        format.html { redirect_to apartment_url(@apartment), status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @apartment_request.update(apartment_request_params)
        format.html { redirect_to apartment_url(@apartment), notice: "Apartment request was successfully updated." }
      else
        format.html { redirect_to apartment_url(@apartment), status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @apartment_request.destroy!

    respond_to do |format|
      format.html { redirect_to apartment_url(@apartment), notice: "Apartment request was successfully destroyed." }
    end
  end

  private

    def set_apartment
      @apartment = Apartment.find(params[:apartment_id])
    end
    # Use callbacks to share common setup or constraints between actions.
    def set_apartment_request
      @apartment_request = @apartment.apartment_requests.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def apartment_request_params
      params.require(:apartment_request).permit(:apartment_id, :user_id, :status)
    end
end

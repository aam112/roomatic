class NeighborhoodsController < PublicController
  before_action :set_city
  before_action :set_neighborhood, only: %i[show edit update destroy]
  before_action :set_form_values, only: %i[new edit create update]

  # GET /cities/:city_id/neighborhoods
  def index
    @neighborhoods = @city.neighborhoods
  end

  # GET /cities/:city_id/neighborhoods/1
  def show
  end

  # GET /cities/:city_id/neighborhoods/new
  def new
    @neighborhood = @city.neighborhoods.build
    set_form_values
  end

  # GET /cities/:city_id/neighborhoods/1/edit
  def edit
    set_form_values
  end

  # POST /cities/:city_id/neighborhoods
  def create
    @neighborhood = @city.neighborhoods.build(neighborhood_params)

    respond_to do |format|
      if @neighborhood.save
        format.html { redirect_to city_neighborhood_path(@city, @neighborhood), notice: "Neighborhood was successfully created." }
        format.json { render :show, status: :created, location: city_neighborhood_url(@city, @neighborhood) }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @neighborhood.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /cities/:city_id/neighborhoods/1
  def update
    respond_to do |format|
      if @neighborhood.update(neighborhood_params)
        format.html { redirect_to city_neighborhood_path(@city, @neighborhood), notice: "Neighborhood was successfully updated." }
        format.json { render :show, status: :ok, location: city_neighborhood_url(@city, @neighborhood) }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @neighborhood.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /cities/:city_id/neighborhoods/1
  def destroy
    @neighborhood.destroy
    respond_to do |format|
      format.html { redirect_to city_path(@city), notice: "Neighborhood was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

    def set_city
      @city = City.find(params[:city_id])
    end

    def set_neighborhood
      @neighborhood = @city.neighborhoods.find(params[:id])
    end

    def neighborhood_params
      params.require(:neighborhood).permit(:name, :city_id)
    end

    def set_form_values
      @neighborhoods = @city.neighborhoods
    end
end

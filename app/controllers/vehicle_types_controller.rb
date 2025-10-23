class VehicleTypesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_vehicle_type, only: [:edit, :update, :destroy]

  def index
    @vehicle_types = VehicleType.all
  end

  def new
    @vehicle_type = VehicleType.new
  end

  def create
    @vehicle_type = VehicleType.new(vehicle_type_params)
    if @vehicle_type.save
      redirect_to vehicle_types_path, notice: "Vehicle type added!"
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @vehicle_type.update(vehicle_type_params)
      redirect_to vehicle_types_path, notice: "Updated successfully!"
    else
      render :edit
    end
  end

  
  def destroy
    if @vehicle_type.vehicles.exists?
      redirect_to vehicle_types_path, alert: "Cannot delete this type because vehicles are using it."
    else
      @vehicle_type.destroy
      redirect_to vehicle_types_path, notice: "Vehicle type deleted successfully."
    end
  end



  private

  def set_vehicle_type
    @vehicle_type = VehicleType.find(params[:id])
  end

  def vehicle_type_params
    params.require(:vehicle_type).permit(:name, :base_rate)
  end
end

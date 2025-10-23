class TollPlazasController < ApplicationController
  before_action :authenticate_user!
  before_action :set_toll_plaza, only: [:edit, :update, :destroy]

  def index
    @toll_plazas = TollPlaza.all
  end

  def new
    @toll_plaza = TollPlaza.new
  end

  def create
    @toll_plaza = TollPlaza.new(toll_plaza_params)
    if @toll_plaza.save
      redirect_to toll_plazas_path, notice: "Toll Plaza added!"
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @toll_plaza.update(toll_plaza_params)
      redirect_to toll_plazas_path, notice: "Plaza updated!"
    else
      render :edit
    end
  end

  def destroy
    @toll_plaza.destroy
    redirect_to toll_plazas_path, notice: "plaza deleted!"
  end

  private

  def set_toll_plaza
    @toll_plaza = TollPlaza.find(params[:id])
  end

  def toll_plaza_params
    params.require(:toll_plaza).permit(:name, :location)
  end
end

class TollRecordsController < ApplicationController
  before_action :authenticate_user!

  def index
    @toll_records = TollRecord.includes(:vehicle, :toll_plaza).all
  end

  def show
    @toll_record = TollRecord.find(params[:id])
  end

  def new
    @toll_record = TollRecord.new
    @vehicles = Vehicle.all
    @plazas = TollPlaza.all
  end

  def create
    @toll_record = TollRecord.new(toll_record_params)
    @toll_record.operator_id = current_user.id

    rule = PricingRule.find_by(vehicle_type_id: @toll_record.vehicle.vehicle_type_id)
    @toll_record.amount = rule.fixed_rate if rule

    if @toll_record.save
      Payment.create!(
        toll_record: @toll_record,
        amount: @toll_record.amount,
        method: "cash",
        status: "success"
      )
      redirect_to @toll_record, notice: "Toll recorded successfully!"
    else
      render :new
    end
  end

  private

  def toll_record_params
    params.require(:toll_record).permit(:vehicle_id, :toll_plaza_id, :payment_status)
  end
end

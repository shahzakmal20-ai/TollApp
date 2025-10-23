module Admin
  class DashboardController < ApplicationController
    before_action :authenticate_user!
    before_action :authorize_admin!

    def index
      @operators = User.where(role: "operator")
      @vehicles = Vehicle.includes(:vehicle_type)
      @toll_plazas = TollPlaza.all
      @toll_records = TollRecord.includes(:vehicle, :toll_plaza, :payment)
      @payments = Payment.includes(:toll_record)

      # Summary
      @total_revenue = @payments.sum(:amount)
      @total_tolls = @toll_records.count
      @total_vehicles = @vehicles.count
    end

    private

    def authorize_admin!
      redirect_to root_path, alert: "Access denied!" unless current_user.admin?
    end
  end
end


module Operator
  class DashboardController < ApplicationController
    before_action :authenticate_user!
    before_action :authorize_operator!

    def index
      @vehicles = Vehicle.includes(:vehicle_type)
      @toll_records = current_user.toll_records.includes(:vehicle, :toll_plaza)
      @vehicle = Vehicle.new
      @toll_record = TollRecord.new
    end

    private

    def authorize_operator!
      redirect_to root_path, alert: "Access denied!" unless current_user.operator?
    end
  end
end



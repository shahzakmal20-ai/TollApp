class PaymentsController < ApplicationController
    before_action :authenticate_user!

def index
  @payments = Payment.includes(:toll_record).all
  @total_amount = @payments.sum(:amount)
  @toll_record_count = @payments.count
end
  def show
    @payment = Payment.find(params[:id])
  end
end

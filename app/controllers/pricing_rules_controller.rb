class PricingRulesController < ApplicationController
 before_action :authenticate_user!
  before_action :set_pricing_rule, only: [:edit, :update, :destroy]

  def index
    @pricing_rules = PricingRule.includes(:vehicle_type)
  end

  def new
    @pricing_rule = PricingRule.new
    @vehicle_types = VehicleType.all
  end

  def create
    @pricing_rule = PricingRule.new(pricing_rule_params)
    if @pricing_rule.save
      redirect_to pricing_rules_path, notice: "Pricing rule created!"
    else
      render :new
    end
  end

  def edit
    @vehicle_types = VehicleType.all
  end

  def update
    if @pricing_rule.update(pricing_rule_params)
      redirect_to pricing_rules_path, notice: "Pricing rule updated!"
    else
      render :edit
    end
  end

  def destroy
    @pricing_rule.destroy
    redirect_to pricing_rules_path, notice: "Rule deleted!"
  end

  private

  def set_pricing_rule
    @pricing_rule = PricingRule.find(params[:id])
  end

  def pricing_rule_params
    params.require(:pricing_rule).permit(:vehicle_type_id, :fixed_rate)
  end
end

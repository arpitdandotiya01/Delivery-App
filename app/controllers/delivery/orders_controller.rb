class Delivery::OrdersController < ApplicationController
  before_action :authenticate_user
  before_action :authorize_delivery_partner

  def index
    @orders = Order.where(delivery_partner: current_user.id, status: "assigned")
  end

  def update
    @order = Order.find(params[:id])

    if @order.delivery_partner_id == current_user.id && @order.update(status: "delivered")
      redirect_to delivery_orders_path, notice: "Order marked as delivered."
    else
      redirect_to delivery_orders_path, alert: "Access Denied"
    end
  end

  private

  def authorize_delivery_partner
    redirect_to root_path, alert: "Access denied." unless current_user.delivery_partner?
  end
end

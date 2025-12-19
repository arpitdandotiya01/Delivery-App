class OrdersController < ApplicationController
  before_action :authenticate_user
  before_action :authorize_customer

  def new
    @order = Order.new
  end

  def create
    @order = current_user.orders.build(order_params)
    if @order.save
      redirect_to orders_path, notice: "Order placed successfully."
    else
      render :new
    end
  end

  def index
    @orders = current_user.orders
  end

  private

  def order_params
    params.require(:order).permit(:total_amount)
  end

  def authorize_customer
    redirect_to root_path, alert: "Access denied." unless current_user.customer?
  end
end

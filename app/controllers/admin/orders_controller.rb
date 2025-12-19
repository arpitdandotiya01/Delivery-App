class Admin::OrdersController < ApplicationController
  before_action :authenticate_user
  before_action :authorize_admin

  def index
    @orders = Order.all
  end

  def edit
    @order = Order.find(params[:id])
    @delivery_partners = User.delivery_partner
  end

  def update
    @order = Order.find(params[:id])

    if @order.update(order_params.merge(status: "assigned"))
      redirect_to admin_orders_path, notice: "Delivery person assigned successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def order_params
    params.require(:order).permit(:delivery_partner_id)
  end
end

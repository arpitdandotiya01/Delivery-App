class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.integer :customer_id
      t.integer :delivery_partner_id
      t.string :status
      t.decimal :total_amount

      t.timestamps
    end
  end
end

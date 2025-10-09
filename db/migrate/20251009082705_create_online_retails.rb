class CreateOnlineRetails < ActiveRecord::Migration[8.0]
  def change
    create_table :online_retails do |t|
      t.string :invoice
      t.string :stock_code
      t.string :description
      t.integer :quantity
      t.string :invoice_date
      t.float  :price
      t.integer :customer_id
      t.string :country

      t.timestamps
    end
  end
end

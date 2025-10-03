class CreateForecasts < ActiveRecord::Migration[7.1]
  def change
    create_table :forecasts do |t|
      t.string :address
      t.string :zip
      t.boolean :cached

      t.timestamps
    end
  end
end

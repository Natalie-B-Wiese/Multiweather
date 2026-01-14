class CreateForecasts < ActiveRecord::Migration[8.0]
  def change
    create_table :forecasts do |t|
      t.string :name
      t.decimal :latitude, precision: 5, scale: 2
      t.decimal :longitude, precision: 5, scale: 2
      t.string :timezone

      t.timestamps
    end
  end
end

class RemoveTimezoneFromForecast < ActiveRecord::Migration[8.0]
  def change
    remove_column :forecasts, :timezone, :text
  end
end

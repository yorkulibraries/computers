class RemoveLocationIdFromComputer < ActiveRecord::Migration[4.2]
  def change
    remove_column :computers, :location_id
  end
end

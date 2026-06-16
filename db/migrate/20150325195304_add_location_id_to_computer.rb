class AddLocationIdToComputer < ActiveRecord::Migration[4.2]
  def change
    add_column :computers, :location_id, :integer
  end
end

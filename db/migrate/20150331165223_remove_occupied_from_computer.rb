class RemoveOccupiedFromComputer < ActiveRecord::Migration[4.2]
  def change
    remove_column :computers, :occupied
  end
end

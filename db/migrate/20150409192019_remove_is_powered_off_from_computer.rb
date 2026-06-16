class RemoveIsPoweredOffFromComputer < ActiveRecord::Migration[4.2]
  def change
    remove_column :computers, :is_powered_off
  end
end

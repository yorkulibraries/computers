class AddDefaultValueToComputerIsPoweredOff < ActiveRecord::Migration[4.2]
  def change
    change_column :computers, :is_powered_off, :boolean, :default => false
  end
end

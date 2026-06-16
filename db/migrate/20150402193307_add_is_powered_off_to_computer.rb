class AddIsPoweredOffToComputer < ActiveRecord::Migration[4.2]
  def change
    add_column(:computers, :is_powered_off, :boolean)
  end
end

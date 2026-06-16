class AddPowerOnTimeToComputer < ActiveRecord::Migration[4.2]
  def change
    add_column(:computers, :power_on_time, :datetime)
  end
end

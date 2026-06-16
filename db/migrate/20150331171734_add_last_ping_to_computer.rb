class AddLastPingToComputer < ActiveRecord::Migration[4.2]
  def change
    add_column(:computers, :last_ping, :datetime)
  end
end

class AddLastKeepAliveToComputer < ActiveRecord::Migration[4.2]
  def change
    add_column :computers, :last_keep_alive, :datetime
  end
end

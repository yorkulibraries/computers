class RemoveLogonTimeFromComputer < ActiveRecord::Migration[4.2]
  def change
    remove_column :computers, :logon_time
  end
end

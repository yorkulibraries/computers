class AddLogonTimeToComputer < ActiveRecord::Migration[4.2]
  def change
    add_column(:computers, :logon_time, :datetime)
  end
end

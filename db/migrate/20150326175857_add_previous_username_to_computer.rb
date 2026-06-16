class AddPreviousUsernameToComputer < ActiveRecord::Migration[4.2]
  def change
    add_column :computers, :previous_username, :string
  end
end

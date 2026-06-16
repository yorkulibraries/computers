class CreateFloors < ActiveRecord::Migration[4.2]
  def change
    create_table :floors do |t|
      t.string :name
      t.integer :position
      t.boolean :deleted, null: false, default: false
      t.string :map
      t.integer :location_id

      t.timestamps null: false
    end
  end
end

class CreateRacePeople < ActiveRecord::Migration[7.2]
  def change
    create_table :race_people do |t|
      t.timestamps
      t.integer :race_id
      t.integer :person_id
    end
  end
end

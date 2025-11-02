class CreateEfforts < ActiveRecord::Migration[8.1]
  def change
    create_table :efforts do |t|
      t.string :name

      t.timestamps
    end
  end
end

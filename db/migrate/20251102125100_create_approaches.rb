class CreateApproaches < ActiveRecord::Migration[8.1]
  def change
    create_table :approaches do |t|
      t.string :name

      t.timestamps
    end
  end
end

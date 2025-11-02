class AddBoostsToConcept < ActiveRecord::Migration[8.1]
  def change
    add_column :concepts, :boosts, :integer, default: 0, null: false
  end
end

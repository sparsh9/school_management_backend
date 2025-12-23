class CreateProgresses < ActiveRecord::Migration[7.2]
  def change
    create_table :progresses do |t|
      t.references :student, null: false, foreign_key: { to_table: :users }
      t.references :batch, null: false, foreign_key: true
      t.integer :percentage_completed, default: 0

      t.timestamps
    end
  end
end

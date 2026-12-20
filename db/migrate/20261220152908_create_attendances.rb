class CreateAttendances < ActiveRecord::Migration[8.1]
  def change
    create_table :attendances, primary_key: [:user_id, :event_id] do |t|
      t.references :user, null: false, foreign_key: true
      t.references :event, null: false, foreign_key: true

      t.timestamps
    end
  end
end

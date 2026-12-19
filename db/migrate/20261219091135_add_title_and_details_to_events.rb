class AddTitleAndDetailsToEvents < ActiveRecord::Migration[8.1]
  def change
    add_column :events, :title, :string, null: false
    add_column :events, :details, :text
  end
end

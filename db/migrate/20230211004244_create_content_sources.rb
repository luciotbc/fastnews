class CreateContentSources < ActiveRecord::Migration[7.0]
  def change
    create_table :content_sources do |t|
      t.string :name, null: false, index: { unique: true }
      t.string :url, null: false
      t.string :bio
      t.boolean :active, null: false, default: true, index: true

      t.timestamps
    end
  end
end

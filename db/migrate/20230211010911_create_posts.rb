class CreatePosts < ActiveRecord::Migration[7.0]
  def change
    create_table :posts do |t|
      t.references :content_source, null: false, foreign_key: true, index: true
      t.string :title
      t.string :link
      t.string :body_raw
      t.string :body
      t.string :summary
      t.string :author
      t.datetime :published_at

      t.timestamps
    end
  end
end

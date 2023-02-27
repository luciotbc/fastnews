class AddShowImagesToContentSource < ActiveRecord::Migration[7.0]
  def change
    add_column :content_sources, :show_images, :boolean, default: true
  end
end

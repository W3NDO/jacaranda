class CreatePodcasts < ActiveRecord::Migration[8.0]
  def change
    create_table :podcasts do |t|
      t.integer :origin_id
      t.string :title
      t.string :url
      t.string :original_url
      t.string :link
      t.text :description
      t.string :author
      t.string :owner_name
      t.string :image
      t.string :artwork
      t.datetime :last_update_time
      t.datetime :last_crawl_time
      t.datetime :last_parse_time

      t.timestamps
    end
  end
end

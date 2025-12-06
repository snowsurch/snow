class CreateTweetTagcRelations < ActiveRecord::Migration[7.2]
  def change
    create_table :tweet_tagc_relations do |t|
      t.references :tweet, null: false, foreign_key: true
      t.references :tagc, null: false, foreign_key: true

      t.timestamps
    end
  end
end

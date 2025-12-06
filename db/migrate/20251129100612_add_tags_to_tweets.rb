class AddTagsToTweets < ActiveRecord::Migration[7.2]
  def change
    add_column :tweets, :tag, :string
  end
end

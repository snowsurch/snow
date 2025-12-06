class Tweet < ApplicationRecord
  has_one_attached :image
  belongs_to :user

  has_many :tweet_tags, dependent: :destroy
  has_many :tags, through: :tweet_tags

  has_many :tweet_tagc_relations, dependent: :destroy
  has_many :tagcs, through: :tweet_tagc_relations   # ← dependent は消す！
end

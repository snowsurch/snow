class TweetTagcRelation < ApplicationRecord
  belongs_to :tweet
  belongs_to :tagc
end

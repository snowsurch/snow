class TweetsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  def index
    # N+1対策
    @tweets = Tweet.includes(:user, :tags, :tagcs).all

    # =========================
    # ① キーワード検索
    # =========================
    if params[:search].present?
      keyword = "%#{params[:search]}%"
      @tweets = @tweets.joins(:user).where(
        "tweets.title LIKE :kw OR tweets.body LIKE :kw OR users.name LIKE :kw",
        kw: keyword
      )
    end

    # =========================
    # ② 地域検索（Tag）
    # =========================
    if params[:tag_id].present?
      @tweets = @tweets.joins(:tags).where(tags: { id: params[:tag_id] }).distinct
    end

    if params[:tag_ids].present?
      @tweets = @tweets.joins(:tags).where(tags: { id: params[:tag_ids] }).distinct
    end

    # =========================
    # ③ ジャンル検索（Tagc）
    # =========================
    if params[:tagc_ids].present?
      @tweets = @tweets.joins(:tagcs).where(tagcs: { id: params[:tagc_ids] }).distinct
    end

    @tweets = @tweets.order(created_at: :desc)
  end

  def new
    @tweet = Tweet.new
  end

  def create
    @tweet = Tweet.new(tweet_params)
    @tweet.user_id = current_user.id

    if @tweet.save
      redirect_to tweets_path, notice: "投稿が完了しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @tweet = Tweet.find(params[:id])
  end

  def destroy
    tweet = Tweet.find(params[:id])
    tweet.destroy
    redirect_to tweets_path
  end

  def edit
    @tweet = Tweet.find(params[:id])
  end

  def update
    @tweet = Tweet.find(params[:id])

    if @tweet.update(tweet_params)
      redirect_to tweet_path(@tweet), notice: "投稿を更新しました！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def tweet_params
    params.require(:tweet).permit(
      :title,
      :body,
      :image,
      tag_ids: [],   # 地域（Tag）
      tagc_ids: []   # ジャンル（Tagc）
    )
  end
end

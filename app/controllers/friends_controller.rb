# 友だち（Friend）の公開ページ。一覧・詳細・登録・編集・削除を扱う。
class FriendsController < ApplicationController
  before_action :set_friend, only: %i[show edit update destroy]

  # GET /friends
  # 友だちの一覧を表示する。
  #
  # 戻り値:: なし
  def index
    @friends = Friend.all
  end

  # GET /friends/1
  # 友だちの詳細を表示する。
  #
  # 戻り値:: なし
  def show
  end

  # GET /friends/new
  # 新規登録フォームを表示する。
  #
  # 戻り値:: なし
  def new
    @friend = Friend.new
  end

  # GET /friends/1/edit
  # 編集フォームを表示する。
  #
  # 戻り値:: なし
  def edit
  end

  # POST /friends
  # 友だちを登録する。失敗したら 422 でフォームを表示し直す。
  #
  # 戻り値:: なし
  def create
    @friend = Friend.new(friend_params)

    if @friend.save
      redirect_to @friend, notice: "Friend was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /friends/1
  # 友だちを更新する。失敗したら 422 でフォームを表示し直す。
  #
  # 戻り値:: なし
  def update
    if @friend.update(friend_params)
      redirect_to @friend, notice: "Friend was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /friends/1
  # 友だちを削除して一覧へ戻る。
  #
  # 戻り値:: なし
  def destroy
    @friend.destroy!
    redirect_to friends_path, notice: "Friend was successfully destroyed.", status: :see_other
  end

  private

  # URL の id から対象の友だちを読み込み、@friend に入れる。
  #
  # 戻り値:: 読み込んだ Friend
  def set_friend
    @friend = Friend.find(params.expect(:id))
  end

  # 登録・更新で受け付けるパラメーター。
  #
  # 戻り値:: 許可したパラメーター（name と avatar）
  def friend_params
    params.expect(friend: %i[name avatar])
  end
end

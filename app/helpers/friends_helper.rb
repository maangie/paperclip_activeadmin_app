# 友だち（Friend）の表示に使うヘルパー。管理画面（ActiveAdmin）と公開ページの両方で使う。
module FriendsHelper
  # 友だちのアバター画像の img タグを返す。アバターがなければ nil を返す。
  #
  # friend:: 表示する Friend
  # options:: image_tag に渡すオプション（alt など）
  # 戻り値:: img タグ。アバターがなければ nil
  def avatar_image_tag(friend, **options)
    return unless friend.avatar.present?

    image_tag friend.avatar.url, alt: friend.name, **options
  end
end

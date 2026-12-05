require "test_helper"

# Friend モデルのテスト。アバター画像の添付と Content-Type の検証を確かめる。
class FriendTest < ActiveSupport::TestCase
  # PNG 画像はアバターとして保存できる。
  test "PNG 画像をアバターとして保存できる" do
    friend = build_friend("avatar.png")

    assert friend.save, friend.errors.full_messages.join(", ")
    assert_equal "avatar.png", friend.avatar_file_name
    assert_equal "image/png", friend.avatar_content_type
    assert_predicate friend.avatar_file_size, :positive?
  end

  # 画像でないファイルはアバターとして受け付けない。
  test "画像でないファイルはアバターにできない" do
    friend = build_friend("not_image.txt")

    assert_not friend.valid?
    assert friend.errors.key?(:avatar_content_type)
  end

  # アバターなしでも保存できる（旧アプリと同じく、必須はフォーム側でだけ指定する）。
  test "アバターなしでも保存できる" do
    assert Friend.new(name: "鈴木一郎").save
  end

  private

  # test/fixtures/files のファイルをアバターにした Friend を作る（保存はしない）。
  #
  # filename:: test/fixtures/files 内のファイル名
  # 戻り値:: 未保存の Friend
  def build_friend(filename)
    Friend.new(name: "鈴木一郎", avatar: File.open(file_fixture(filename)))
  end
end

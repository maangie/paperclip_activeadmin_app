require "test_helper"

# 友だちの管理画面（/admin/friends）の結合テスト。
class AdminFriendsTest < ActionDispatch::IntegrationTest
  # 一覧には名前・アバター画像・ファイルサイズが表示される。アバターのない友だちがいても表示できる。
  test "一覧を表示できる" do
    with_avatar = create_friend_with_avatar

    get admin_friends_path

    assert_response :success
    assert_select "td.col-name", text: with_avatar.name
    assert_select "td.col-name", text: friends(:one).name
    assert_select "td.col-avatar img[src*='avatar.png']", count: 1
    assert_select "td.col-avatar_file_size", text: "0 KB"
  end

  # 新規登録フォームには名前とアバター画像の入力欄がある。
  test "新規登録フォームを表示できる" do
    get new_admin_friend_path

    assert_response :success
    assert_select "form[enctype='multipart/form-data']"
    assert_select "input[type=text][name='friend[name]']"
    assert_select "input[type=file][name='friend[avatar]']"
  end

  # フォームから名前とアバター画像を登録できる。
  test "アバター画像付きで登録できる" do
    assert_difference "Friend.count", 1 do
      post admin_friends_path, params: { friend: { name: "高橋次郎", avatar: upload("avatar.png", "image/png") } }
    end

    friend = Friend.order(:id).last
    assert_redirected_to admin_friend_path(friend)
    assert_equal "高橋次郎", friend.name
    assert_equal "avatar.png", friend.avatar_file_name
  end

  # 画像でないファイルは登録できず、エラー付きでフォームが表示し直される。
  test "画像でないファイルは登録できない" do
    assert_no_difference "Friend.count" do
      post admin_friends_path, params: { friend: { name: "高橋次郎", avatar: upload("not_image.txt", "text/plain") } }
    end

    assert_response :success
    assert_select "form#new_friend"
    assert_select "#friend_avatar_input.error"
  end

  # 詳細画面にはアバター画像が表示される。アバターがなくてもエラーにならない。
  test "詳細を表示できる" do
    get admin_friend_path(create_friend_with_avatar)
    assert_response :success
    assert_select "img[src*='avatar.png']"

    get admin_friend_path(friends(:one))
    assert_response :success
  end

  # 名前を変更できる。
  test "更新できる" do
    friend = friends(:one)

    patch admin_friend_path(friend), params: { friend: { name: "山田三郎" } }

    assert_redirected_to admin_friend_path(friend)
    assert_equal "山田三郎", friend.reload.name
  end

  # 削除できる。
  test "削除できる" do
    assert_difference "Friend.count", -1 do
      delete admin_friend_path(friends(:one))
    end

    assert_redirected_to admin_friends_path
  end

  private

  # test/fixtures/files のファイルをアップロード用に包む。
  #
  # filename:: test/fixtures/files 内のファイル名
  # content_type:: ファイルの Content-Type
  # 戻り値:: Rack::Test::UploadedFile
  def upload(filename, content_type)
    fixture_file_upload(filename, content_type)
  end

  # アバター画像付きの友だちを保存して返す。
  #
  # 戻り値:: 保存済みの Friend
  def create_friend_with_avatar
    Friend.create!(name: "伊藤四郎", avatar: upload("avatar.png", "image/png"))
  end
end

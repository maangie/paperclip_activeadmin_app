require "test_helper"

# 友だちの公開ページ（/friends）のテスト。
class FriendsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @friend = friends(:one)
  end

  # 一覧に名前と、詳細・編集・削除の操作が表示される。
  test "一覧を表示できる" do
    get friends_url

    assert_response :success
    assert_select "td", text: @friend.name
    assert_select "a[href=?]", friend_path(@friend), text: "Show"
    assert_select "form[action=?] button[data-turbo-confirm]", friend_path(@friend), text: "Destroy"
  end

  # 新規登録フォームには名前とアバター画像の入力欄がある。
  test "新規登録フォームを表示できる" do
    get new_friend_url

    assert_response :success
    assert_select "form[enctype='multipart/form-data']"
    assert_select "input[type=file][name='friend[avatar]']"
  end

  # 名前とアバター画像を登録できる。
  test "アバター画像付きで登録できる" do
    avatar = fixture_file_upload("avatar.png", "image/png")
    assert_difference "Friend.count", 1 do
      post friends_url, params: { friend: { name: "高橋次郎", avatar: avatar } }
    end

    friend = Friend.order(:id).last
    assert_redirected_to friend_url(friend)
    assert_equal "avatar.png", friend.avatar_file_name
  end

  # 画像でないファイルは登録できず、422 でフォームが表示し直される。
  test "画像でないファイルは登録できない" do
    avatar = fixture_file_upload("not_image.txt", "text/plain")
    assert_no_difference "Friend.count" do
      post friends_url, params: { friend: { name: "高橋次郎", avatar: avatar } }
    end

    assert_response :unprocessable_content
    assert_select "#error_explanation"
  end

  # 詳細にはアバター画像が表示される。アバターがなくてもエラーにならない。
  test "詳細を表示できる" do
    with_avatar = Friend.create!(name: "伊藤四郎", avatar: fixture_file_upload("avatar.png", "image/png"))

    get friend_url(with_avatar)
    assert_response :success
    assert_select "img[src*='avatar.png'][alt=?]", with_avatar.name

    get friend_url(@friend)
    assert_response :success
    assert_select "img", count: 0
  end

  # 編集フォームを表示できる。
  test "編集フォームを表示できる" do
    get edit_friend_url(@friend)

    assert_response :success
  end

  # 名前を変更できる。
  test "更新できる" do
    patch friend_url(@friend), params: { friend: { name: "山田三郎" } }

    assert_redirected_to friend_url(@friend)
    assert_equal "山田三郎", @friend.reload.name
  end

  # 画像でないファイルには更新できず、422 でフォームが表示し直される。
  test "画像でないファイルには更新できない" do
    patch friend_url(@friend), params: { friend: { avatar: fixture_file_upload("not_image.txt", "text/plain") } }

    assert_response :unprocessable_content
    assert_nil @friend.reload.avatar_file_name
  end

  # 削除して一覧へ戻る。
  test "削除できる" do
    assert_difference "Friend.count", -1 do
      delete friend_url(@friend)
    end

    assert_redirected_to friends_url
  end
end

# 友だち（Friend）の管理画面。一覧・詳細・登録・編集・削除と、アバター画像のアップロードを扱う。
# 参考: https://spin.atomicobject.com/2016/07/23/file-upload-active-admin-paperclip/
ActiveAdmin.register Friend do
  permit_params :name, :avatar

  index do
    selectable_column
    id_column

    column :name

    column "Avatar" do |friend|
      image_tag friend.avatar.url if friend.avatar.present?
    end

    column :avatar_file_size, sortable: :avatar_file_size do |friend|
      "#{friend.avatar_file_size / 1024} KB" if friend.avatar_file_size
    end

    column :created_at
    actions
  end

  show do
    image_tag friend.avatar.url if friend.avatar.present?
  end

  form do |f|
    inputs do
      f.input :name
      f.input :avatar, required: true, as: :file
    end

    f.actions
  end
end

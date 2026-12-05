# 友だち（名前とアバター画像）を保存する friends テーブルを作る。
class CreateFriends < ActiveRecord::Migration[8.1]
  # friends テーブルを作る。アバター画像の列は Paperclip の t.attachment で追加する。
  #
  # 戻り値:: なし
  def change
    create_table :friends do |t|
      t.string :name, default: "", null: false
      t.attachment :avatar

      t.timestamps
    end
  end
end

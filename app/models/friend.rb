# 友だち。名前と、Paperclip で保存するアバター画像を持つ。
class Friend < ApplicationRecord
  # アバター画像として受け付ける Content-Type
  AVATAR_CONTENT_TYPES = %w[image/jpg image/jpeg image/png image/gif].freeze

  has_attached_file :avatar

  validates_attachment :avatar, content_type: { content_type: AVATAR_CONTENT_TYPES }

  # Ransack（ActiveAdmin の絞り込み）で検索に使ってよい属性。秘密の列はないので全列を許可する。
  #
  # auth_object:: Ransack の認可用オブジェクト（使わない）
  # 戻り値:: 属性名の配列
  def self.ransackable_attributes(_auth_object = nil)
    column_names
  end

  # Ransack で検索に使ってよい関連。関連はないので空。
  #
  # auth_object:: Ransack の認可用オブジェクト（使わない）
  # 戻り値:: 空の配列
  def self.ransackable_associations(_auth_object = nil)
    []
  end
end

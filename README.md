# PaperclipActiveadminApp

友だち（`Friend`）の名前とアバター画像を登録・表示・編集・削除するサンプルアプリです。
ActiveAdmin の管理画面と、scaffold 形式の公開ページの両方から操作できます。
アバター画像は Paperclip（後継フォークの kt-paperclip）で AWS S3 に保存します。

## 動作環境

- Ruby 4.0.10（`.ruby-version` を参照）
- Rails 8.1
- ActiveAdmin 3.5（ログイン機能なし）
- kt-paperclip 8.0
- SQLite 3

## はじめかた

### 1. AWS S3 でバケットを作る

[S3 マネジメントコンソール](https://console.aws.amazon.com/s3)でバケットを作ります。
アバター画像はブラウザから S3 の URL で直接読み込むので、アップロード先（`friends/` 以下）を誰でも読めるようにします。

このアプリはアップロード時に ACL を付けません。バケットの「パブリックアクセスをすべてブロック」のうち、
バケットポリシーに関する 2 項目を外し、次のようなバケットポリシーを設定してください。

```json
{
  "Version": "2012-10-17",
  "Statement": [{
    "Effect": "Allow",
    "Principal": "*",
    "Action": "s3:GetObject",
    "Resource": "arn:aws:s3:::バケット名/friends/*"
  }]
}
```

アプリが使う IAM ユーザーには、このバケットへの `s3:PutObject`、`s3:GetObject`、`s3:DeleteObject` を許可します。

### 2. 環境変数を設定する

プロジェクト直下に `.env` を作り、S3 の接続情報を書きます（`.env` は Git の管理対象外です）。

```bash
S3_BUCKET_NAME=バケット名
AWS_REGION=ap-northeast-1
AWS_ACCESS_KEY_ID=アクセスキー ID
AWS_SECRET_ACCESS_KEY=シークレットアクセスキー
```

画像の URL のホスト名は `s3.<AWS_REGION>.amazonaws.com` になります。変えたいときは `S3_HOST_NAME` を設定してください。

### 3. インストールと起動

```bash
git clone https://github.com/maangie/paperclip_activeadmin_app.git
cd paperclip_activeadmin_app
bundle install
bin/rails db:prepare
bin/rails server
```

## アクセス

- 管理画面の友だちの一覧: http://localhost:3000/admin/friends
- 管理画面のダッシュボード: http://localhost:3000/admin
- 公開ページの友だちの一覧: http://localhost:3000/friends

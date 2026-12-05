require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module PaperclipActiveadminApp
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.1

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks])

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")

    # Paperclip の添付ファイルは AWS S3 に保存する（テスト環境では config/environments/test.rb で上書きする）。
    # 環境変数は起動時ではなく使うときに読む。設定がなくても assets:precompile などは動く。
    # アクセスキーは AWS SDK が AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY などから読む。
    # ACL を無効にしたバケット（2023 年 4 月以降の既定）に合わせて ACL は送らず、公開はバケットポリシーで行う。
    config.paperclip_defaults = {
      storage: :s3,
      bucket: ->(_attachment) { ENV.fetch("S3_BUCKET_NAME") },
      s3_region: ->(_attachment) { ENV.fetch("AWS_REGION") },
      s3_host_name: ->(_attachment) { ENV.fetch("S3_HOST_NAME") { "s3.#{ENV.fetch('AWS_REGION')}.amazonaws.com" } },
      s3_protocol: "https",
      s3_acl_enabled: false
    }
  end
end

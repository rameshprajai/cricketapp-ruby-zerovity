Rails.application.configure do
  config.enable_reloading = true
  config.eager_load = false
  config.consider_all_requests_local = true
  config.cache_store = :memory_store
  config.active_record.migration_error = :page_load
  # Emails are written to tmp/mails instead of being sent.
  config.action_mailer.delivery_method = :file
  config.action_mailer.file_settings = { location: Rails.root.join("tmp/mails") }
  config.action_mailer.default_url_options = { host: "localhost", port: 3000 }
end

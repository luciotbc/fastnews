# frozen_string_literal: true

# Use protocol 2 to support RedisCloud on Heroku ref: https://github.com/mperham/sidekiq/issues/5594#issuecomment-1302321968
redis_config = { protocol: 2, url: ENV['REDIS_URL'] || ENV['REDISCLOUD_URL'] || 'redis://localhost:6379/' }

Sidekiq.configure_server do |config|
  config.redis = redis_config
end

Sidekiq.configure_client do |config|
  config.redis = redis_config
end

schedule_file = 'config/schedule.yml'
Sidekiq::Cron::Job.load_from_hash YAML.load_file(schedule_file) if File.exist?(schedule_file) && Sidekiq.server?

# frozen_string_literal: true

redis_config = { url: ENV['REDIS_URL'] || ENV['REDISCLOUD_URL'] || 'redis://localhost:6379/0/cache' }

Sidekiq.configure_server do |config|
  config.redis = redis_config
end

Sidekiq.configure_client do |config|
  config.redis = redis_config
end

schedule_file = 'config/schedule.yml'
Sidekiq::Cron::Job.load_from_hash YAML.load_file(schedule_file) if File.exist?(schedule_file) && Sidekiq.server?

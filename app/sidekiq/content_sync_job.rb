# frozen_string_literal: true

class ContentSyncJob
  include Sidekiq::Job

  def perform(*_args)
    ContentSync.new.run

    # ContentSummarization.new.run if Rails.env.production?
  end
end

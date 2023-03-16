# frozen_string_literal: true

module Types
  class PostType < Types::BaseObject
    field :id, ID, null: false
    field :author, String, null: true
    field :body, String, null: true
    field :body_raw, String, null: true
    def body_raw
      # tests
      ActionController::Base.helpers.sanitize(object.body_raw, tags: %w[p br]).gsub('<br>', '').gsub('<p></p>',
                                                                                                     '').squish.presence
    end
    field :content_source, Types::ContentSourceType, null: false
    field :link, String, null: false
    field :published_at, GraphQL::Types::ISO8601DateTime, null: true
    field :summary, String, null: true
    field :title, String, null: false
    field :image_url, String, null: true
    field :image_urls, [String], null: true
  end
end

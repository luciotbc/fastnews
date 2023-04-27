# frozen_string_literal: true

module Types
  class PostType < Types::BaseObject
    field :id, ID, null: false
    field :author, String, null: true
    field :body, String, null: true
    field :content_source, Types::ContentSourceType, null: false
    field :link, String, null: false
    field :published_at, GraphQL::Types::ISO8601DateTime, null: true
    field :summary, String, null: true
    field :title, String, null: false
    field :image_url, String, null: true
    field :image_urls, [String], null: true
  end
end

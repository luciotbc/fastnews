# frozen_string_literal: true

module Types
  class PostType < Types::BaseObject
    field :id, ID, null: false
    field :content_source, Types::ContentSourceType, null: false
    field :title, String, null: false
    field :link, String, null: false
    field :summary, String, null: true
    field :author, String, null: true
    field :published_at, GraphQL::Types::ISO8601DateTime, null: true
  end
end

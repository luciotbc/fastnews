# frozen_string_literal: true

module Types
  class ContentSourceType < Types::BaseObject
    field :name, String, null: false
    field :url, String, null: false
    field :bio, String, null: true
  end
end

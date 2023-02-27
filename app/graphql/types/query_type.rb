# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject
    # Add `node(id: ID!) and `nodes(ids: [ID!]!)`
    include GraphQL::Types::Relay::HasNodeField
    include GraphQL::Types::Relay::HasNodesField

    # Add root-level fields here.
    # They will be entry points for queries on your schema.
    field :posts, Types::PostType.connection_type, null: true

    def posts
      Post.where.not(body: nil, summary: nil).includes(:content_source).order(published_at: :desc).limit(100)
    end
  end
end

# frozen_string_literal: true

class ContentSourceResource < Avo::BaseResource
  self.title = :id
  self.includes = []
  # self.search_query = -> do
  #   scope.ransack(id_eq: params[:q], m: "or").result(distinct: false)
  # end

  field :id, as: :id
  # Fields generated from the model
  field :name, as: :text
  field :posts, as: :number do |model|
    model.posts.count
  end
  field :url, as: :text, hide_on: [:index]
  field :bio, as: :text
  field :show_images, as: :boolean
  field :active, as: :boolean
end

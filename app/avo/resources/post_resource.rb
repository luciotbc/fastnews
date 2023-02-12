# frozen_string_literal: true

class PostResource < Avo::BaseResource
  self.title = :id
  self.includes = []
  # self.search_query = -> do
  #   scope.ransack(id_eq: params[:q], m: "or").result(distinct: false)
  # end

  field :id, as: :id, link_to_resource: true
  # Fields generated from the model
  field :content_source_id, as: :number
  field :title, as: :text
  field :link, as: :text
  field :body_raw, as: :text
  field :body, as: :text
  field :summary, as: :text
  field :author, as: :text
  field :published_at, as: :date_time
  # add fields here
end

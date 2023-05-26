# frozen_string_literal: true

class PostResource < Avo::BaseResource
  self.title = :id
  self.includes = []
  # self.search_query = -> do
  #   scope.ransack(id_eq: params[:q], m: "or").result(distinct: false)
  # end

  field :id, as: :id, link_to_resource: true
  # Fields generated from the model
  field :content_source, as: :has_one, name: 'Source'

  field 'Has summary', as: :boolean do |model, _resource, _view|
    model.summary.present?
  rescue StandardError
    false
  end

  field 'Has body', as: :boolean do |model, _resource, _view|
    model.body.present?
  rescue StandardError
    false
  end

  field 'Has Body Raw', as: :boolean do |model, _resource, _view|
    model.body_raw.present?
  rescue StandardError
    false
  end

  field 'Has Image', as: :boolean do |model, _resource, _view|
    model.image_url.present?
  rescue StandardError
    false
  end

  field 'Images', as: :number do |model, _resource, _view|
    model.extract_image_urls.size
  rescue StandardError
    0
  end

  field :image_url, as: :external_image

  field :title, as: :text, format_using: ->(value) { value.truncate(50) }
  field :link, as: :text, format_using: lambda { |value|
                                          link_to(value.truncate(50), value, target: '_blank', rel: 'noopener')
                                        }

  field :summary, as: :textarea
  field :body, as: :textarea
  field :body_raw, as: :trix
  field :author, as: :text, hide_on: [:index]
  field :published_at, as: :date_time
  # add fields here
end

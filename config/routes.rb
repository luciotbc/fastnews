# frozen_string_literal: true

Rails.application.routes.draw do
  root 'components#index'

  # GraphiQL
  mount GraphiQL::Rails::Engine, at: '/graphiql', graphql_path: '/graphql' if Rails.env.development?
  post '/graphql', to: 'graphql#execute'

  # Devise
  devise_for :users

  # Avo admin
  authenticate :user do
    mount Avo::Engine, at: Avo.configuration.root_path
  end

  # Sidekiq
  require 'sidekiq/web'
  require 'sidekiq/cron/web'

  mount Sidekiq::Web => '/sidekiq'
end

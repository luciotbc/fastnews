# frozen_string_literal: true

Rails.application.routes.draw do
  require 'sidekiq/web'
  require 'sidekiq/cron/web'

  root 'components#index'

  mount GraphiQL::Rails::Engine, at: '/graphiql', graphql_path: '/graphql' if Rails.env.development?
  post '/graphql', to: 'graphql#execute'

  devise_for :users

  authenticate :user do
    mount Avo::Engine, at: Avo.configuration.root_path
    mount Sidekiq::Web => '/sidekiq'
  end
end

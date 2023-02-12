# frozen_string_literal: true

Rails.application.routes.draw do
  devise_for :users

  authenticate :user do
    mount Avo::Engine, at: Avo.configuration.root_path
  end

  root 'components#index'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
end

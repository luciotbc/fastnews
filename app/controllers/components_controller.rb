# frozen_string_literal: true

class ComponentsController < ApplicationController
  def index
    @posts = Post.all.order(published_at: :desc)
  end
end

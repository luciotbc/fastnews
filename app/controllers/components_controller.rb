# frozen_string_literal: true

class ComponentsController < ApplicationController
  respond_to :html, :json

  def index
    @posts = Post.joins(:content_source).includes(:content_source).where(published_at: Date.today.all_day).order(published_at: :desc)
    respond_with(@posts)
  end
end

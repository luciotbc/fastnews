# frozen_string_literal: true

class ContentSummarization < ApplicationAction
  def run
    Post.where(summary: nil).each do |post|
      post.update(summary: AiApi::Client.summarization(post.body)) if post.body.present? && post.summary.blank?
    end
  end
end

# frozen_string_literal: true

class ContentSummarization < ApplicationAction
  def run
    Post.where(summary: nil, created_at: Date.yesterday..).each do |post|
      post.update(summary: AiApi::OpenAi.summarization(post.body).strip) if post.body.present? && post.summary.blank?
    end
  end
end

# frozen_string_literal: true

class ContentSync < ApplicationAction
  def run
    ContentSource.active.each do |content_source|
      URI.parse(content_source.url).open do |rss|
        feed = RSS::Parser.parse(rss)
        feed.items.each do |item|
          sync_post(content_source, item).save!
        end
      end
    end
  end

  private

  def sync_post(content_source, item)
    Post.find_or_initialize_by(content_source_id: content_source.id, published_at: item.pubDate) do |p|
      p.author = item.author
      p.body = clean_body(item.description)
      p.body_raw = item.description
      p.link = item.link
      p.published_at = item.pubDate
      p.title = item.title
    end
  end

  def clean_body(body)
    ActionController::Base.helpers.strip_tags(body).squish.presence
  end
end

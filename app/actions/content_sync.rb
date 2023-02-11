# frozen_string_literal: true

class ContentSync < ApplicationAction
  def run
    ContentSource.active.each do |content_source|
      URI.open(content_source.url) do |rss|
        feed = RSS::Parser.parse(rss)
        feed.items.each do |item|
          sync_post(content_source, item).save!
        end
      end
    end
  end

  private

  def sync_post(content_source, item)
    Post.find_or_initialize_by(content_source_id: content_source.id, link: item.link) do |p|
      p.title = item.title
      p.description = item.description
      p.author = item.author
      p.published_at = item.pubDate
    end
  end
end

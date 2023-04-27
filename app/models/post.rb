# frozen_string_literal: true

class Post < ApplicationRecord
  belongs_to :content_source

  delegate :show_images, to: :content_source

  def image_url
    imgs = image_urls
    imgs.present? ? imgs.first : nil
  end

  def image_urls
    return unless show_images

    html_strs = body_raw.scan(/"(.*?)"/im).map do |i|
      i[0].to_s
    end

    urls = html_strs.select { |i| i =~ /(.jpg|.png|.jpeg|.gif)/im }.reject do |i|
      ['.jpg', '.gif', '.png', '.jpeg', '.webp'].include?(i)
    end

    urls.select { |img| /^http/i.match?(img) }
  end
end

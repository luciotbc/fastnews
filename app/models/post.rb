# frozen_string_literal: true

class Post < ApplicationRecord
  belongs_to :content_source

  delegate :show_images, to: :content_source

  def image_url
    return unless show_images

    imgs = extract_image_urls
    imgs.present? ? imgs.first : nil
  end

  def extract_image_urls
    html_strs = body_raw.scan(/"(.*?)"/im).map do |i|
      i[0].to_s
    end

    urls = html_strs.select { |i| i =~ /(.jpg|.png|.jpeg|.gif)/im }.reject do |i|
      ['.jpg', '.gif', '.png',
       '.jpeg'].include?(i)
    end

    begin
      urls.map { |img| /^http/i.match?(img) ? img : URI.join(url, img) }
    rescue NameError
      []
    end
  end
end

# frozen_string_literal: true

class Post < ApplicationRecord
  belongs_to :content_source
end

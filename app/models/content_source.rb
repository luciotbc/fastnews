# frozen_string_literal: true

class ContentSource < ApplicationRecord
  scope :active, -> { where(active: true) }
end

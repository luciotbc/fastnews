# frozen_string_literal: true

class PublishedFilter < Avo::Filters::BooleanFilter
  self.name = 'Published filter'
  # self.visible = -> do
  #   true
  # end

  def apply(_request, query, _values)
    query
  end

  def options
    {}
  end
end

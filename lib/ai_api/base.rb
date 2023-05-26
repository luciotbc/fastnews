# frozen_string_literal: true

module AiApi
  class Base
    class << self
      def summarization(text)
        raise NotImplementedError, 'method summarization should be implemented in a concrete class'
      end
    end
  end
end

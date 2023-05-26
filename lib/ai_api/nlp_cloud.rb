# frozen_string_literal: true

require 'nlpcloud'

module AiApi
  class NLPCloud < Base
    NPLCLOUD_TOKEN = Rails.application.credentials.nplcloud.token
    DEFAULT_LANGUAGE = 'pt-br'

    class << self
      def client(model)
        NLPCloud::Client.new(
          model,
          AiApi::Client::NPLCLOUD_TOKEN,
          gpu: false,
          lang: AiApi::Client::DEFAULT_LANGUAGE
        )
      end

      def summarization(text)
        client('bart-large-cnn').summarization(text)['summary_text']
      end
    end
  end
end

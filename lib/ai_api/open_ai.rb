# frozen_string_literal: true

module AiApi
  class OpenAi < Base
    OPENAI_TOKEN = Rails.application.credentials.openai.token

    class << self
      def client
        OpenAI::Client.new(access_token: OPENAI_TOKEN)
      end

      def summarization(text)
        response = client.completions(
          parameters: {
            model: 'text-davinci-003',
            prompt: "Resuma a notícia para um aluno do ensino fundamental: #{text}",
            temperature: 0.7,
            max_tokens: 256,
            top_p: 1,
            frequency_penalty: 0,
            presence_penalty: 0
          }
        )
        response['choices'].first['text']
      end
    end
  end
end

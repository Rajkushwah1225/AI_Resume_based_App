class ResumeAnalyzer
  def self.analyze(text)
    client = OpenaiService.client

    response = client.chat(
      parameters: {
        model: 'gpt-4o-mini',
        messages: [
          {
            role: 'user',
            content: "Extract skills from this resume: #{text}"
          }
        ]
      }
    )

    response.dig('choices', 0, 'message', 'content')
  end
end
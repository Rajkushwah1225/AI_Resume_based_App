class ResumeProcessingJob < ApplicationJob
  queue_as :default

  def perform(resume_id)
    resume = Resume.find(resume_id)

    text = 'Sample extracted resume text'

    ai_result = ResumeAnalyzer.analyze(text)

    resume.update(extracted_text: ai_result)
  end
end
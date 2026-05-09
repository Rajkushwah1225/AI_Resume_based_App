class ResumesController < ApplicationController
  def create
    user = current_user

    resume = user.resumes.new
    resume.file.attach(params[:file])

    if resume.save
      ResumeProcessingJob.perform_later(resume.id)

      render json: {
        message: 'Resume uploaded successfully'
      }
    else
      render json: {
        errors: resume.errors.full_messages
      }
    end
  end
end
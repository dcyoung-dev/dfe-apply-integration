class DfEApplications::InterviewsController < ApplicationController
  def index
    provider = Provider.find(params[:provider_id])
    dfe_application = provider.dfe_applications.find(params[:dfe_application_id])
    dfe_interviews = dfe_application.to_resource.interviews.map do |interview|
      DfEInterview.new(interview.to_h)
    end

    render locals: {
      provider: provider,
      dfe_application: dfe_application,
      dfe_interviews: dfe_interviews,
    }
  end

  def new
    provider = Provider.find(params[:provider_id])
    dfe_application = provider.dfe_applications.find(params[:dfe_application_id])

    dfe_interview = DfEInterview.new(
      provider_code: dfe_application.to_resource.course.provider_code
    )

    render locals: {
      provider:,
      dfe_application:,
      dfe_interview:
    }
  end

  def create
    provider = Provider.find(params[:provider_id])
    dfe_application = provider.dfe_applications.find(params[:dfe_application_id])

    dfe_interview = DfEInterview.new(dfe_interview_params)

    if dfe_interview.save
      client = DfE::Client.for_provider(provider:)
      api_application = client.interviews.create(
        dfe_application_id: dfe_application.to_resource.id,

        attribution_full_name: "Vendor Integration",
        attribution_email: "vendor@integrations.test",
        attribution_user_id: "system",
        meta_timestamp: Time.zone.now.iso8601,

        **dfe_interview.to_api_create_params)
      dfe_application.update_from_api(api_application)

      redirect_to provider_dfe_application_interviews_path(provider, dfe_application), notice: "Interview created"
    else
      render :new, locals: {
        provider: provider,
        dfe_application: dfe_application,
        dfe_interview: dfe_interview,
      }, status: :unprocessable_entity
    end
  end

  def edit
    provider = Provider.find(params[:provider_id])
    dfe_application = provider.dfe_applications.find(params[:dfe_application_id])
    dfe_interview_id = params[:id]
    dfe_interview = dfe_application.to_resource.interviews.find { |interview| interview.id == dfe_interview_id }

    dfe_interview = DfEInterview.new(
      **dfe_interview.to_h,
    )

    render locals: {
      provider:,
      dfe_application:,
      dfe_interview:
    }
  end

  def update
    provider = Provider.find(params[:provider_id])
    dfe_application = provider.dfe_applications.find(params[:dfe_application_id])
    dfe_interview_id = params[:id]
    dfe_interview = dfe_application.to_resource.interviews.find { |interview| interview.id == dfe_interview_id }

    dfe_interview = DfEInterview.new(**dfe_interview.to_h, **dfe_interview_params)

    if dfe_interview.save
      client = DfE::Client.for_provider(provider:)
      api_application = client.interviews.update(
        dfe_application_id: dfe_application.to_resource.id,
        dfe_interview_id: dfe_interview.id,

        attribution_full_name: "Vendor Integration",
        attribution_email: "vendor@integrations.test",
        attribution_user_id: "system",
        meta_timestamp: Time.zone.now.iso8601,

        **dfe_interview.to_api_update_params)
      dfe_application.update_from_api(api_application)

      redirect_to provider_dfe_application_interviews_path(provider, dfe_application), notice: "Interview updated"
    else
      render :new, locals: {
        provider: provider,
        dfe_application: dfe_application,
        dfe_interview: dfe_interview,
      }, status: :unprocessable_entity
    end
  end

  private

  def dfe_interview_params
    params.require(:dfe_interview).permit(
      :provider_code,
      :date_and_time,
      :location,
      :additional_details,
    )
  end
end

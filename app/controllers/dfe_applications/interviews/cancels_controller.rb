class DfEApplications::Interviews::CancelsController < ApplicationController
  def new
    provider = Provider.find(params[:provider_id])
    dfe_application = provider.dfe_applications.find(params[:dfe_application_id])

    dfe_interviews = dfe_application.to_resource.interviews.map do |interview|
      DfEInterview.new(interview.to_h)
    end

    dfe_interview = dfe_interviews.find { |interview| interview.id == params[:interview_id].to_i }

    render locals: {
      provider: provider,
      dfe_application: dfe_application,
      dfe_interview: dfe_interview,
    }
  end

  def create
    provider = Provider.find(params[:provider_id])
    dfe_application = provider.dfe_applications.find(params[:dfe_application_id])
    dfe_interview_id = params[:interview_id]
    dfe_interview = dfe_application.to_resource.interviews.find { |interview| interview.id == dfe_interview_id }

    client = DfE::Client.for_provider(provider:)

    api_application = client.interviews.cancel(
      dfe_application_id: dfe_application.to_resource.id,
      dfe_interview_id: dfe_interview.id,

      attribution_full_name: "Vendor Integration",
      attribution_email: "vendor@integrations.test",
      attribution_user_id: "system",
      meta_timestamp: Time.zone.now.iso8601,
      **cancel_interview_params.to_h.symbolize_keys
    )
    dfe_application.update_from_api(api_application)

    redirect_to provider_dfe_application_interviews_path(provider, dfe_application), notice: "Interview cancelled"
  end

  private

  def cancel_interview_params
    params.require(:dfe_interview).permit(:reason)
  end
end

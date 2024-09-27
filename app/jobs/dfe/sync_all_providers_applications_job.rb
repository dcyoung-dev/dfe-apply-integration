class DfE::SyncAllProvidersApplicationsJob < ApplicationJob
  queue_as :default

  def perform
    Provider.find_each do |provider|
      client = DfE::Client.for_provider(provider: provider)

      api_applications = client.applications.all

      api_applications.each do |api_application|
        dfe_application_id = api_application.id

        dfe_application = provider.dfe_applications.find_or_initialize_by(dfe_application_id: dfe_application_id)
        dfe_application.update(data: api_application.to_deep_h)

        SyncDfEApplicationToAdmissionApplicationJob.perform_later(dfe_application.id)
      end
    end
  end

end

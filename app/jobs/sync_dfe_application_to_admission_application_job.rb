class SyncDfEApplicationToAdmissionApplicationJob < ApplicationJob
  queue_as :default

  def perform(dfe_application_id)
    dfe_application = DfEApplication.find(dfe_application_id)
    dfe_application_resource = dfe_application.to_resource
    provider = dfe_application.provider

    admission_application = provider.admission_applications
                                    .find_or_initialize_by(dfe_application_id: dfe_application_resource.id)
    candidate_name = [
      dfe_application_resource.candidate.first_name,
      dfe_application_resource.candidate.last_name
    ].join(" ")

    status = dfe_application_resource.status

    admission_application.update(candidate_name:, status: )
  end
end

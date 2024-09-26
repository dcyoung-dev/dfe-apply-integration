class DfE::SyncApplicationsJob < ApplicationJob
  queue_as :default

  def perform
    Provider.find_each do |provider|
      client = DfE::Client.for_provider(provider: provider)

      api_applications = client.applications.all

      api_applications.each do |api_application|
        dfe_application_id = api_application.id

        dfe_application = provider.dfe_applications.find_or_initialize_by(dfe_application_id: dfe_application_id)
        dfe_application.update(data: openstruct_to_h(api_application))
      end
    end
  end

  def openstruct_to_h(object)
    object.to_h.transform_values do |value|
      if value.is_a?(OpenStruct)
        openstruct_to_h(value)
      else
        if value.is_a?(Array)
          value.map { |v| v.is_a?(String) ? v : openstruct_to_h(v) }
        else
          value
        end
      end
    end
  end
end

# frozen_string_literal: true

class DfE::ApplicationsResource < DfE::Resource

  def all(**params)
    default_params = { since: 7.years.ago.iso8601, page: 1, per_page: 10 }

    fetch_collection("applications", params: params.with_defaults(default_params), type: DfE::Application)
  end

  def find(dfe_application_id:)
    DfE::Application.new get_request("applications/#{dfe_application_id}").body.dig("data")
  end
end

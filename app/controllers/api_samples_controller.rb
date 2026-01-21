class APISamplesController < ApplicationController
  before_action :set_provider, only: %i[ show ]
  def show
    provider = @provider

    client = DfE::Client.for_provider(provider: provider)

    api_response = client.get("applications", { since: 7.years.ago.iso8601, page: 1, per_page: 10 })

    render json: api_response
  end

  private

  def set_provider
    @provider = Provider.find(params[:provider_id])
  end
end

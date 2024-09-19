class APISamplesController < ApplicationController
  before_action :set_provider, only: %i[ show ]
  def show
    provider = Provider.first

    client = client_for(provider)

    api_response = client.get("applications", { since: 7.years.ago.iso8601, page: 1, per_page: 10 })

    render json: api_response
  end

  private

  def client_for(provider)
    route_url = "http://localhost:3000/api/v1"
    api_token = provider.api_token

    Faraday.new(route_url) do |conn|
      conn.request :authorization, :Bearer, api_token
      conn.request :json

      conn.response :dates
      conn.response :json, content_type: "application/json"
    end
  end

  def set_provider
    @provider = Provider.find(params[:provider_id])
  end
end

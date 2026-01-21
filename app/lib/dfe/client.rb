# frozen_string_literal: true

module DfE
  class Client
    # TODO: Point this URL at the sandbox environment
    # This is only needed for the API samples
    BASE_URL = "https://sandbox.apply-for-teacher-training.service.gov.uk/api"
    attr_reader :api_token, :adapter, :version

    def self.for_provider(provider:)
      new(api_token: provider.api_token)
    end

    def initialize(api_token:, version: "v1", adapter: Faraday.default_adapter, stubs: nil)
      @api_token = api_token
      @adapter = adapter
      @version = version

      # Test stubs for requests
      @stubs = stubs
    end

    def applications
      DfE::ApplicationsResource.new(self)
    end

    def interviews
      DfE::InterviewsResource.new(self)
    end

    def notes
      DfE::NotesResource.new(self)
    end

    def test_data
      DfE::TestDataResource.new(self)
    end

    def connection
      @connection ||= Faraday.new(versioned_base_url) do |conn|
        conn.request :authorization, :Bearer, api_token
        conn.request :json

        conn.response :dates
        conn.response :json, content_type: "application/json"

        conn.adapter adapter, stubs
      end
    end

    private

    attr_reader :stubs

    def versioned_base_url
      BASE_URL + "/#{version}"
    end

  end
end

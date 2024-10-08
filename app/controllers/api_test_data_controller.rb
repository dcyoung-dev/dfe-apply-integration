class APITestDataController < ApplicationController
  def show
    render locals: { provider: }
  end

  def create
    client = DfE::Client.for_provider(provider:)
    client.test_data.create

    redirect_to provider_api_test_data_path(provider)
  end

  def destroy
    client = DfE::Client.for_provider(provider:)
    client.test_data.destroy

    redirect_to provider_api_test_data_path(provider)
  end

  private

  def provider
    @provider ||= Provider.find(params[:provider_id])
  end
end

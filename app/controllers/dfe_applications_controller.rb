class DfEApplicationsController < ApplicationController
  def index
    provider = Provider.find(params[:provider_id])

    pagination, dfe_applications = pagy(provider.dfe_applications)

    render locals: { provider:, dfe_applications:, pagination: }
  end

  def show
    provider = Provider.find(params[:provider_id])
    dfe_application = provider.dfe_applications.find(params[:id])

    render locals: { provider:, dfe_application: dfe_application }
  end
end

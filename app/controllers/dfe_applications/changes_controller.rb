class DfEApplications::ChangesController < ApplicationController
  def index
    provider = Provider.find(params[:provider_id])
    dfe_application = provider.dfe_applications.find(params[:dfe_application_id])

    pagination, changes = pagy(dfe_application.audits.where(action: 'update').order(created_at: :desc))

    render locals: {
      provider:,
      dfe_application: dfe_application,
      changes: changes,
      pagination:
    }
  end
end

class SyncApplicationsController < ApplicationController
  def create
    DfE::SyncProviderApplicationsJob.perform_later(provider: provider)

    redirect_back(fallback_location: provider_path(provider), notice: "Syncing applications for #{provider.name}")
  end

  private

  def provider
    @provider ||= Provider.find(params[:provider_id])
  end
end

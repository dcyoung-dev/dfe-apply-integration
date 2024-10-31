class DfE::SyncAllProvidersApplicationsJob < ApplicationJob
  queue_as :default

  def perform
    jobs = Provider.find_each.map do |provider|
      DfE::SyncProviderApplicationsJob.new(provider:)
    end

    ActiveJob.perform_all_later(jobs)
  end
end

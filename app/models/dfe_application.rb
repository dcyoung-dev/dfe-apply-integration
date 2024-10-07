class DfEApplication < ApplicationRecord
  audited
  belongs_to :provider

  def to_resource
    DfE::Application.new(data)
  end

  # @param [DfE::Application] api_application
  def update_from_api(api_application)
    self.update(data: api_application.to_deep_h)
    SyncDfEApplicationToAdmissionApplicationJob.perform_later(self.id)
  end
end

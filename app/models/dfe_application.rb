class DfEApplication < ApplicationRecord
  audited
  belongs_to :provider

  def to_resource
    DfE::Application.new(data)
  end
end

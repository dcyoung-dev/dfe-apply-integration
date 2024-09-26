# frozen_string_literal: true

class DfE::Application < DfE::Object
  def initialize(attrs)
    flattened_attrs = attrs.fetch("attributes", nil) || attrs
    attributes = { id: attrs["id"], **flattened_attrs }
    super(attributes)
  end
end

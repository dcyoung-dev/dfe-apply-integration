# frozen_string_literal: true

class DfEApplicationChange < Audited::Audit
  def changed_data
    Hashdiff.diff(auditable.data, audited_changes.fetch("data", {})[0])
  end
end

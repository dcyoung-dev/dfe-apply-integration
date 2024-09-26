require 'ostruct'

class DfE::Object < ::OpenStruct
  def initialize(attributes)
    super to_ostruct(attributes)
  end

  def to_ostruct(obj)
    if obj.is_a?(Hash)
      OpenStruct.new(obj.map { |key, val| [ key, to_ostruct(val) ] }.to_h)
    elsif obj.is_a?(Array)
      obj.map { |o| to_ostruct(o) }
    else
      # Assumed to be a primitive value
      obj
    end
  end

  def to_deep_h
    openstruct_to_h(self)
  end

  def openstruct_to_h(object)
    object.to_h.transform_values do |value|
      if value.is_a?(OpenStruct)
        openstruct_to_h(value)
      else
        if value.is_a?(Array)
          value.map { |v| v.is_a?(String) ? v : openstruct_to_h(v) }
        else
          value
        end
      end
    end
  end
end

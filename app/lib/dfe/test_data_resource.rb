# frozen_string_literal: true

class DfE::TestDataResource < DfE::Resource
  def create(**params)
    payload_params = [
      :count,
      :courses_per_application,
      :for_training_courses,
      :for_ratified_courses,
      :for_test_provider_courses,
      :previous_cycle,
      :next_cycle,
      :incomplete_references
    ]
    payload = params.select { |k, v| k.in?(payload_params) }.compact_blank
    response = post_request("test-data/generate", body: payload)
    response_data = response.body.dig("data")

    DfE::Object.new(response_data) # message: "OK"
  end

  def destroy
    response = post_request("test-data/clear", body: {})
    response_data = response.body.dig("data")

    DfE::Object.new(response_data) # message: "OK"
  end
end

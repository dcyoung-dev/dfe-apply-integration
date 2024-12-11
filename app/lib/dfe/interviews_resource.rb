# frozen_string_literal: true

class DfE::InterviewsResource < DfE::Resource

  # @param [number] dfe_application_id
  # @param [string] attribution_full_name
  # @param [string] attribution_email
  # @param [Object] attribution_user_id
  # @param [nil|string] meta_timestamp
  # @param [string] provider_code
  # @param [string] date_and_time
  # @param [string] location
  # @param [nil|string] additional_details
  # @return [DfE::Application]
  def create(dfe_application_id:,
             attribution_full_name:,
             attribution_email:,
             attribution_user_id:,
             meta_timestamp: Time.zone.now.iso8601,
             provider_code:, date_and_time:, location:, additional_details: nil
  )
    interview_data = {
      provider_code: provider_code,
      date_and_time: date_and_time,
      location: location,
      additional_details: additional_details
    }
    meta_data = {
      attribution: {
        full_name: attribution_full_name,
        email: attribution_email,
        user_id: attribution_user_id
      },
      timestamp: meta_timestamp
    }

    payload = {
      data: interview_data,
      meta: meta_data
    }

    response = post_request("applications/#{dfe_application_id}/interviews/create", body: payload)
    response_data = response.body.dig("data")

    DfE::Application.new(response_data)
  end

  # @param [number, String] dfe_application_id
  # @param [number, String] dfe_interview_id
  # @param [string] attribution_full_name
  # @param [string] attribution_email
  # @param [Object] attribution_user_id
  # @param [nil|string] meta_timestamp
  # @param [string] provider_code
  # @param [string] date_and_time
  # @param [string] location
  # @param [nil|string] additional_details
  # @return [DfE::Application]
  def update(dfe_application_id:,
             dfe_interview_id:,
             attribution_full_name:,
             attribution_email:,
             attribution_user_id:,
             meta_timestamp: Time.zone.now.iso8601,
             provider_code:, date_and_time:, location:, additional_details: nil
  )
    interview_data = {
      provider_code: provider_code,
      date_and_time: date_and_time,
      location: location,
      additional_details: additional_details
    }
    meta_data = {
      attribution: {
        full_name: attribution_full_name,
        email: attribution_email,
        user_id: attribution_user_id
      },
      timestamp: meta_timestamp
    }

    payload = {
      data: interview_data,
      meta: meta_data
    }

    response = post_request("applications/#{dfe_application_id}/interviews/#{dfe_interview_id}/update", body: payload)
    response_data = response.body.dig("data")

    DfE::Application.new(response_data)
  end

  def cancel(dfe_application_id:,
             dfe_interview_id:,
             attribution_full_name:,
             attribution_email:,
             attribution_user_id:,
             meta_timestamp: Time.zone.now.iso8601,
             reason:
  )
    meta_data = {
      attribution: {
        full_name: attribution_full_name,
        email: attribution_email,
        user_id: attribution_user_id
      },
      timestamp: meta_timestamp
    }

    cancel_interview_data = {
      reason:
    }

    payload = {
      data: cancel_interview_data,
      meta: meta_data
    }

    response = post_request("applications/#{dfe_application_id}/interviews/#{dfe_interview_id}/cancel", body: payload)
    response_data = response.body.dig("data")

    DfE::Application.new(response_data)
  end
end

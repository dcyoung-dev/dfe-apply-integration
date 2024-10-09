# frozen_string_literal: true

class DfE::NotesResource < DfE::Resource

  # @param [number] dfe_application_id
  # @param [string] attribution_full_name
  # @param [string] attribution_email
  # @param [Object] attribution_user_id
  # @param [nil|string] meta_timestamp
  # @param [string] message
  # @return [DfE::Application]
  def create(dfe_application_id:,
             attribution_full_name:,
             attribution_email:,
             attribution_user_id:,
             meta_timestamp: Time.zone.now.iso8601,
             message:
  )
    note_data = {
      message: message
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
      data: note_data,
      meta: meta_data
    }

    response = post_request("applications/#{dfe_application_id}/notes/create", body: payload)
    response_data = response.body.dig("data")

    DfE::Application.new(response_data)
  end
end

# frozen_string_literal: true

class DfEInterview
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :provider_code, :string
  attribute :date_and_time, :datetime, default: -> { Time.zone.now }
  attribute :location, :string
  attribute :additional_details, :string

  validates :provider_code, presence: true
  validates :date_and_time, presence: true, comparison: { greater_than: Time.zone.now.change(sec: 0) }
  validates :location, presence: true

  attribute :id, :integer
  attribute :cancelled_at, :datetime
  attribute :cancellation_reason, :string
  attribute :created_at, :datetime
  attribute :updated_at, :datetime



  def save
    valid?
  end

  def to_api_create_params
    {
      provider_code: provider_code,
      date_and_time: date_and_time.iso8601,
      location: location,
      additional_details: additional_details,
    }
  end
end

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
  alias_method :to_api_update_params, :to_api_create_params

  def status
    ActiveSupport::StringInquirer.new(internal_status)
  end

  def persisted?
    id.present?
  end

  def polymorphic_path
    ActionView::Base.new.polymorphic_path([:provider, :dfe_application, self])
  end

  private

  def internal_status
    return "cancelled" if cancelled?
    return "scheduled" if scheduled?
    "past"
  end

  def cancelled?
    cancelled_at.present?
  end

  def scheduled?
    date_and_time > Time.zone.now
  end
end

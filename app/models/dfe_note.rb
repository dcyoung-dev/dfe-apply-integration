# frozen_string_literal: true

class DfENote
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :message, :string

  validates :message, presence: true

  attribute :id, :integer
  attribute :author, :string
  attribute :created_at, :datetime
  attribute :updated_at, :datetime



  def save
    valid?
  end

  def to_api_create_params
    {
      message: message,
    }
  end
end

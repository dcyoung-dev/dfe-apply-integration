class Provider < ApplicationRecord
  validates :name, presence: true
  validates_length_of :name, minimum: 3

  validates :api_token, presence: true
  encrypts :api_token

  has_many :dfe_applications, dependent: :delete_all
  has_many :admission_applications, dependent: :delete_all
end

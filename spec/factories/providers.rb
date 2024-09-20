FactoryBot.define do
  factory :provider do
    sequence(:name) { |n| "Provider #{n}" }
    api_token { "test_api_token" }
  end
end

require 'rails_helper'

RSpec.describe DfE::Client, type: :model do
  describe "#api_token" do
    it "returns the api key" do
      client = DfE::Client.new(api_token: "test")
      expect(client.api_token).to eq("test")
    end
  end
end

require "rails_helper"

RSpec.describe "Items", type: :request do
  it "returns the items as JSON" do
    Item.create!(name: "Chips", quantity: 2, par_level: 10)
    get "/items"
    expect(response).to have_http_status(:ok)
    expect(response.parsed_body.first["name"]).to eq("Chips")
  end
end
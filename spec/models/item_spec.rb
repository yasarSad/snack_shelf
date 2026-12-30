require "rails_helper"

RSpec.describe Item do
  it "is low when quantity is below par" do
    item = Item.new(name: "Chips", quantity: 2, par_level: 10)
    expect(item.low_stock?).to eq(true)
  end

  it " is not low if quantity is higher than par" do
    item_2 = Item.new(name: "Pretzals", quantity: 15, par_level: 1)
    expect(item_2.low_stock?).to eq(false)
  end
  it "is not low if quantity is equal to par" do
    item_3 = Item.new(name: "Cheeitz", quantity: 2, par_level: 2)
    expect(item_3.low_stock?).to eq(false)

  end
end


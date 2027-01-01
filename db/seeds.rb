Item.find_by(name: "Pretzals")&.update!(name: "Pretzels")

snacks = [
  ["Chips", 22, 10], ["Pretzels", 4, 12], ["Granola Bars", 30, 20],
  ["Trail Mix", 3, 8], ["Sparkling Water", 48, 24], ["Cold Brew", 6, 6]
]

snacks.each do |name, quantity, par_level|
  Item.find_or_create_by!(name: name) do |item|
    item.quantity = quantity
    item.par_level = par_level
  end
end
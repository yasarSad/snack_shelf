


class Item
    attr_reader :name, :quantity, :par_level
    def initialize(name, quantity, par_level)
        @name = name
        @quantity = quantity
        @par_level = par_level
    
    end

    def low_stock?
    @quantity < @par_level
    end

chips = Item.new("Chips", 2, 10)
puts chips.low_stock?
raise "Name is wrong!" unless chips.name == "Chips"
end
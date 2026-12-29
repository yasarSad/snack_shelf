class Item < ApplicationRecord
    has_many :stock_changes
    def low_stock? 
        quantity < par_level
    end
end

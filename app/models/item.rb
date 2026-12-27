class Item < ApplicationRecord
    def low_stock? 
        quantity < par_level
    end
end

class Item < ApplicationRecord
    has_many :stock_changes
    validates :quantity, numericality: {greater_than_or_equal_to: 0}
    def low_stock? 
        quantity < par_level
    end

    def change_stock!(amount, reason)
        transaction do
            stock_changes.create!(amount: amount, reason: reason)
            update!(quantity: quantity + amount)
        end
    end
end



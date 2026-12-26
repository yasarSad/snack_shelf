def low_stock?(quantity, par_level)
    quantity < par_level
end

puts low_stock?(2,10)
puts low_stock?(15,10)
puts low_stock?(10,10)
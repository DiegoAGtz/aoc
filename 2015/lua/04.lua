local utils = require("utils")
local md5   = require("md5")

local input = utils.get_input(4)
input = input:sub(1, -2) -- remove \n

function calculate_this_much(zeroes, start)
    local prefix = string.rep("0", zeroes)
    local salt = start or 0
    while true do
        local hash = md5.sumhexajit(input..salt)
        if hash:sub(1, zeroes) == prefix then
            break
        end
        salt = salt + 1
    end
    return salt
end

print("Lowest positive number (for 5 zeroes): ", calculate_this_much(5))
print("Lowest positive number (for 6 zeroes): ", calculate_this_much(6))

local utils = require("utils")
local input = utils.get_input(1)
local part_one_counter = 0
local part_two_index   = -1

for i=1, #input do
    local char = input:sub(i, i)
    if char == "("  then
        part_one_counter = part_one_counter + 1
    else
        part_one_counter = part_one_counter - 1
    end
    if part_two_index < 0 and part_one_counter == -1 then
        part_two_index = i
    end
end

print("Part one result: ", part_one_counter)
print("Part two result: ", part_two_index)

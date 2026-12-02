local utils = require("utils")

local input                  = utils.get_input(3)
local part_one_house_counter = 1
local x, y                   = 0, 0
local houses_grid            = {[x] = {[y] = 1}}

for i=1, #input do
    local char = input:sub(i, i)
    if char == ">" then
        x = x+1
    elseif char == "<" then
        x = x-1
    elseif char == "^" then
        y = y+1
    else -- case for (v)
        y = y-1
    end
    houses_grid[x] = houses_grid[x] and houses_grid[x] or {}
    if houses_grid[x][y] == nil then
        houses_grid[x][y] = 1
        part_one_house_counter = part_one_house_counter + 1
    end
end

local x1, y1, x2, y2         = 0, 0, 0, 0
local houses_grid            = {[x1] = {[y1] = 2}}
local part_two_house_counter = 1
for i=1, #input do
    local char = input:sub(i, i)
    local x, y = 0, 0
    if char == ">" then
        x = 1
    elseif char == "<" then
        x = -1
    elseif char == "^" then
        y = 1
    else -- case for (v)
        y = -1
    end
    if i % 2 == 1 then
        x, y = x1 + x, y1 + y
        x1, y1 = x, y
    else
        x, y = x2 + x, y2 + y
        x2, y2 = x, y
    end
    houses_grid[x] = houses_grid[x] and houses_grid[x] or {}
    if houses_grid[x][y] == nil then
        houses_grid[x][y] = 1
        part_two_house_counter = part_two_house_counter + 1
    end
end

print("Counter of houses that received at least one present: ", part_one_house_counter)
print("Counter of houses that received at least one present: ", part_two_house_counter)

local utils = require("utils")
local input = utils.get_input(1)
local max_freq = 0

-- input = "57\n57\n55\n57\n76\n78\n57\n45\n43\n78\n43\n76\n43\n78\n57\n45\n57\n76\n43\n43\n76"

local ids, frequencies = {}, {}
for id in utils.magiclines(input) do
    frequencies[id] = frequencies[id] and frequencies[id] + 1 or 1
end

for k in pairs(frequencies) do
    table.insert(ids, k)
end

table.sort(ids, function(a, b) return frequencies[a] > frequencies[b] end)
print("Result 1: ", tonumber(ids[1]) * tonumber(ids[2]) * tonumber(ids[3]))

table.sort(ids, function(a, b) return frequencies[a] < frequencies[b] end)
print("Result 2: ", tonumber(ids[1]) * tonumber(ids[2]) * tonumber(ids[3]))

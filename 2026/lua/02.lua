local utils = require("utils")
local input = utils.get_input(2)
input = input:gsub("[\r\n]", "")

local map = {["r"]=1, ["o"]=2, ["y"]=3, ["g"]=4, ["b"]=5, ["v"]=6}

function calculate_steps(path)
    local actual_position, steps = map["r"], 0
    for char in path:gmatch(".") do
        if actual_position >= map[char] then
            steps = steps + 6 - actual_position + map[char]
        else
            steps = steps + map[char] - actual_position
        end
        actual_position = map[char]
    end
    return steps
end

assert(calculate_steps("obbvb" ) == 16, "Not equals")
assert(calculate_steps("roygbv") == 11, "Not equals")
assert(calculate_steps("vbgyor") == 30, "Not equals")
assert(calculate_steps("vvvvvv") == 35, "Not equals")

print("Steps (part one):", calculate_steps(input))

map["r"] = 7
function reorder(path)
    local frequencies = {}
    for char in path:gmatch(".") do
        frequencies[char] = frequencies[char] and frequencies[char] + 1 or 1
    end

    local keys = {}
    for k in pairs(frequencies) do table.insert(keys, k) end
    table.sort(keys, function(a, b) return map[a] > map[b] end)

    local newInput = ""

    for _, key in ipairs(keys) do newInput = newInput..string.rep(key, frequencies[key]) end
    return newInput
end

assert(calculate_steps(reorder("rybryb"            )) == 32 , "Not equals")
assert(calculate_steps(reorder("vrvbvg"            )) == 33 , "Not equals")
assert(calculate_steps(reorder("groovyyoyo"        )) == 55 , "Not equals")
assert(calculate_steps(reorder("roygbvroygbvroygbv")) == 103, "Not equals")

print("Steps (part two):", calculate_steps(reorder(input)))

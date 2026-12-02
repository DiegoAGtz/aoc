local utils = require("utils")

function sort_dimensions(a, b, c)
    a = tonumber(a)
    b = tonumber(b)
    c = tonumber(c)
    local tmp = 0
    if b < a then
        tmp = a + b
        b   = a
        a   = tmp - b
    end
    if c < b then
        tmp = b + c
        c   = b
        b   = tmp - c
    end
    return {a, b, c}
end

local input = utils.get_input(2)
local part_one_required_wrapping_paper = 0
local part_two_required_ribbon         = 0

for dimensions in utils.magiclines(input) do
    local l, w, h   = table.unpack(utils.split(dimensions, 'x'))
    l, w, h         = table.unpack(sort_dimensions(l, w, h))
    local area      = 2*l*w + 2*w*h + 2*h*l
    local slack     = l*w
    local volume    = l*w*h
    local smallest_perimeter         = 2*l + 2*w
    part_one_required_wrapping_paper = part_one_required_wrapping_paper + area + slack
    part_two_required_ribbon         = part_two_required_ribbon + smallest_perimeter + volume
end

print(string.format("Required wrapping paper: %d feet", part_one_required_wrapping_paper))
print(string.format("Required ribbon: %d feet", part_two_required_ribbon))

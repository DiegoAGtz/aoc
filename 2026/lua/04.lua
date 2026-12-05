local utils = require("utils")
local input = utils.get_input(4)

function process_input(input)
    local instruction_count = 0
    for barcode in utils.magiclines(input) do
        for i = 1, #barcode do
            local templates = {}
            for j = 1, #barcode, i do
                table.insert(templates, barcode:sub(j, j+i-1))
            end

            local matches = true
            for j = 1, #templates[1] do
                local actual_char = "?"
                for k, template in ipairs(templates) do
                    local current = template:sub(j, j)
                    if current ~= "?" and current ~= actual_char and actual_char ~= "?" and current ~= "" then
                        matches = false
                        break
                    end
                    if current ~= "?" then actual_char = current end
                end
                if not matches then break end
            end

            if matches then
                instruction_count = instruction_count + i
                break
            end
        end
    end
    return instruction_count
end

local ASSERT_ERROR = "Not equals"

assert(process_input("rgbrgbrgbr") == 3, ASSERT_ERROR)
assert(process_input("?rv")        == 2, ASSERT_ERROR)
assert(process_input("o??v???y")   == 5, ASSERT_ERROR)
assert(process_input("??bg?v??")   == 4, ASSERT_ERROR)
assert(process_input("??b?????")   == 1, ASSERT_ERROR)
assert(process_input("???")        == 1, ASSERT_ERROR)
assert(process_input(([[rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???]])) == 16, ASSERT_ERROR)

print("Part one:", process_input(input))

assert(process_input(([[rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r]]):gsub("\n", "")) == 16, ASSERT_ERROR)

print("Part two:", process_input(input:gsub("\n", "")))

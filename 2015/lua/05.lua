local utils = require("utils")
local input = utils.get_input(5)
local part_one_nice_string_counter = 0
local part_two_nice_string_counter = 0

function is_vowel(char)
    return char:match("^[aeiouAEIOU]$")
end

function is_prohibited(str)
    return str == "ab" or str == "cd" or str == "pq" or str == "xy"
end

function is_nice(str)
    local current_char = str:sub(1, 1)
    local vowel_counter = is_vowel(current_char) and 1 or 0
    local has_twice_in_a_row = false

    local previous_char = current_char
    for i=2, #str do
        current_char = str:sub(i, i)
        if is_prohibited(previous_char..current_char) then return false end
        if is_vowel(current_char) then vowel_counter = vowel_counter + 1 end
        if previous_char == current_char then has_twice_in_a_row = true end
        previous_char = current_char
    end
    local res = vowel_counter >= 3 and has_twice_in_a_row
    return res
end

function is_nice_2(str)
    local prev_c, curr_c, next_c = str:sub(1, 1), str:sub(2, 2), str:sub(3, 3)
    local repeats_with_letter_between = false
    local has_duplicated_pair = false
    local pairs = {[prev_c..curr_c]=2}
    for i=2, #str do
        if prev_c == next_c then repeats_with_letter_between = true end
        if not has_duplicated_pair then
            local key = curr_c..next_c
            if pairs[key] ~= nil then
                if pairs[key] < i then
                    has_duplicated_pair = true
                end
            else
                pairs[key] = i + 1
            end
        end
        prev_c, curr_c, next_c = curr_c, next_c, str:sub(i+2, i+2)
    end
    local res = repeats_with_letter_between and has_duplicated_pair
    return res
end

-- input = "qjhvhtzxzqqjkmpb\nxxyxx\nuurcxstgmygtbstg\nieodomkazucvgmuy\naaa\naaaa" -- 2 && 3

for str in utils.magiclines(input) do
    if is_nice(str) then
        part_one_nice_string_counter = part_one_nice_string_counter + 1
    end
    if is_nice_2(str) then
        part_two_nice_string_counter = part_two_nice_string_counter + 1
    end
end

print("Counter of nice strings: ", part_one_nice_string_counter)
print("Counter of real nice strings:", part_two_nice_string_counter)

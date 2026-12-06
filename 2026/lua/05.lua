local utils = require("utils")
local input = utils.get_input(5)

local function apply_button(current_val, button)
    local result = current_val

    if string.match(button, "^%[%d%]$") then
        result = tonumber(string.format("%d%d", result, string.match(button, "%d")))
    elseif string.match(button, "^%[%*%d%]$") then
        result = result * tonumber(string.match(button, "%d"))
    elseif string.match(button, "^%[/%d%]$") then
        result = math.floor(result / tonumber(string.match(button, "%d")))
    elseif string.match(button, "^%[%d%->%d%]$") then
        local before, after = string.match(button, "(%d)%->(%d)")
        local transformed = string.format("%d", result):gsub(before, after)
        result = tonumber(transformed)
    elseif string.match(button, "^%[oct%]$") then
        result = tonumber(string.format("%o", result))
    elseif string.match(button, "^%[bksp%]$") then
        local before = string.format("%d", result)
        before = before:sub(1, #before - 1)
        result = tonumber(before)
    end

    if result == nil or result < 0 then result = 0 end
    return result
end

function calculate_sum_by_max_button_click(input, max_button_click)
    max_button_click = max_button_click or 1
    local buttons = utils.split(input)
    local results = {}

    local function backtrack(depth, current_val)
        if depth == max_button_click then
            results[current_val] = true
            return
        end
        for _, button in ipairs(buttons) do
            local next_val = apply_button(current_val, button)
            backtrack(depth + 1, next_val)
        end
    end

    backtrack(0, 0)

    local total = 0
    for k, _ in pairs(results) do total = total + k end
    return total
end

function calculate_sum_by_max_lenght(input, max_length)
    max_length = max_length or 1
    local top_val = tonumber(string.rep("9", max_length))
    local buttons = utils.split(input)
    local results = {}

    local function backtrack(current_val, starting)
        starting = starting or false
        if results[current_val] == true then return end
        results[current_val] = true
        for _, button in ipairs(buttons) do
            local next_val = apply_button(current_val, button)
            if next_val <= top_val then backtrack(next_val) end
        end
    end

    backtrack(0, true)

    local total = 0
    for k, _ in pairs(results) do total = total + k end
    return total
end

function run_first_half_test(input, expected)
    local got = calculate_sum_by_max_button_click(input, 3)
    assert(got == expected, string.format("Not equals, expected: %s got: %s", expected, got))
end

function run_second_half_test(input, expected)
    local got = calculate_sum_by_max_lenght(input, 4)
    assert(got == expected, string.format("Not equals, expected: %s got: %s", expected, got))
end

run_first_half_test("[9] [*9] [/2] [1->9] [oct] [bksp]", 4268)
print("First half:", calculate_sum_by_max_button_click(input, 3))

run_second_half_test("[9] [*9] [/2] [1->9] [oct] [bksp]", 35332647)
print("Second half:", calculate_sum_by_max_lenght(input, 4))

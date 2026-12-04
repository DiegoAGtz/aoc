local utils = require("utils")
local input = utils.get_input(3)

function get_forest_layout(grid)
    local m = {rows=0, cols=0, trees={}}
    local r, c = 1, 1

    for line in utils.magiclines(grid) do
        c = 1
        for tile in line:gmatch(".") do
            if tile == "#" then
                if m.trees[r] == nil then m.trees[r] = {} end
                m.trees[r][c] = true
            end
            c = c + 1
        end
        r = r + 1
    end
    m.rows, m.cols = r-1, c-1
    return m
end

function get_number_of_rotated_squares(forest, find_rotated)
    if find_rotated == nil then
        find_rotated = true
    end
    local number_of_squares = 0
    for r, row in pairs(forest.trees) do
        for c, col in pairs(row) do
            for i = 1, forest.rows-r do
                local stop_cols = find_rotated and forest.cols - c or 0
                for j = 0, stop_cols do
                    if (
                        forest.trees[r+i] ~= nil and forest.trees[r+i][c+j] ~= nil
                        and forest.trees[r+j] ~= nil and forest.trees[r+j][c-i] ~= nil
                        and forest.trees[r+i+j] ~= nil and forest.trees[r+i+j][c+j-i] ~= nil
                    ) then
                        number_of_squares = number_of_squares + 1
                    end
                end
            end
        end
    end
    return number_of_squares
end

function get_number_of_squares(forest)
    return get_number_of_rotated_squares(forest, false)
end

local ASSERT_ERROR = "Not equals"

-- one square

assert(get_number_of_squares(get_forest_layout([[#...#
.....
.....
.....
#...#]])) == 1, ASSERT_ERROR)

assert(get_number_of_squares(get_forest_layout([[.#..#
.....
.....
.#..#
.....]])) == 1, ASSERT_ERROR)

assert(get_number_of_squares(get_forest_layout([[.....
.....
.##..
.##..
.....]])) == 1, ASSERT_ERROR)

assert(get_number_of_squares(get_forest_layout([[#.###
.##.#
##.##
.#.#.
.##.#]])) == 1, ASSERT_ERROR)

-- two squares

assert(get_number_of_squares(get_forest_layout([[#..#
.##.
.##.
#..#]])) == 2, ASSERT_ERROR)

assert(get_number_of_squares(get_forest_layout([[#...#
.....
..#.#
.....
#.#.#]])) == 2, ASSERT_ERROR)

assert(get_number_of_squares(get_forest_layout([[#...#..
.......
..#...#
.......
#...#..
.......
..#...#]])) == 2, ASSERT_ERROR)

assert(get_number_of_squares(get_forest_layout([[.##..
.##.#
.....
#.##.
..##.]])) == 2, ASSERT_ERROR)

-- five squares

assert(get_number_of_squares(get_forest_layout([[#.#.#
.....
#.#.#
.....
#.#.#]])) == 5, ASSERT_ERROR)

assert(get_number_of_squares(get_forest_layout([[#####
#####
#####
#####
#####]])) == 30, ASSERT_ERROR)

print("Number of squares:", get_number_of_squares(get_forest_layout(input)))

-- Part two
-- One square

assert(get_number_of_rotated_squares(get_forest_layout([[#...#
.....
.....
.....
#...#]])) == 1, ASSERT_ERROR)

assert(get_number_of_rotated_squares(get_forest_layout([[.#...
....#
.....
#....
...#.]])) == 1, ASSERT_ERROR)

assert(get_number_of_rotated_squares(get_forest_layout([[..#..
.....
#...#
.....
..#..]])) == 1, ASSERT_ERROR)

assert(get_number_of_rotated_squares(get_forest_layout([[....#..
.......
#......
.......
......#
.......
..#....]])) == 1, ASSERT_ERROR)

-- Five squares

assert(get_number_of_rotated_squares(get_forest_layout([[#.###
.##.#
##.##
.#.#.
.##.#]])) == 5, ASSERT_ERROR)

-- Six squares

assert(get_number_of_rotated_squares(get_forest_layout([[#..#..#
.......
.......
#..#..#
.......
.......
#..#..#]])) == 6, ASSERT_ERROR)

assert(get_number_of_rotated_squares(get_forest_layout([[..#....
....#..
.#....#
...#...
#....#.
..#....
....#..]])) == 6, ASSERT_ERROR)

-- 196 squares

assert(get_number_of_rotated_squares(get_forest_layout([[#######
#######
#######
#######
#######
#######
#######]])) == 196, ASSERT_ERROR)

print("Number of squares (two):", get_number_of_rotated_squares(get_forest_layout(input)))

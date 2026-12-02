local M = {}

local function load_env(filename)
  local env = {}
  local file = io.open(filename or ".env", "r")
  if not file then return env end

  for line in file:lines() do
    if not line:match("^%s*#") and not line:match("^%s*$") then
      local key, value = line:match("^%s*([%w_]+)%s*=%s*(.-)%s*$")
      if key and value then
        value = value:gsub('^"(.*)"$', "%1"):gsub("^'(.*)'$", "%1")
        env[key] = value
      end
    end
  end

  file:close()
  return env
end

local env = load_env(".env")

function M.get_input(day)
    local session  = env.AOC_SESSION
    if session == nil then error("You need to provide your session key first") end
    local endpoint = string.format("https://adventofcode.com/2026/day/%d/input", day)
    local command  = string.format("curl -b session=%s -X GET %s", session, endpoint)
    local handle   = io.popen(command)
    local input    = handle:read("*a")
    handle:close()
    return input
end

function M.split(str, sep)
    sep = sep or "%s"
    local result = {}
    for part in string.gmatch(str, "([^" .. sep .. "]+)") do
        table.insert(result, part)
    end
    return result
end

function M.magiclines(s)
  if s:sub(-1) ~= "\n" then
    s = s .. "\n"
  end
  return s:gmatch("(.-)\r?\n")
end

function M.printTable(table)
    for k, v in pairs(table) do
        print(k, v)
    end
end

function M.printTableForeignBased(index, t)
    for _, key in ipairs(index) do
        print(key, t[key])
    end
end

return M

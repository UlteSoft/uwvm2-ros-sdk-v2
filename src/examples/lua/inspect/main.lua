local inspect = require("inspect")

local alerts = {
  {priority = 2, sector = "west"},
  {priority = 9, sector = "east"},
  {priority = 9, sector = "central"},
}
table.sort(alerts, function(first, second)
  if first.priority == second.priority then
    return first.sector < second.sector
  end
  return first.priority > second.priority
end)
assert(alerts[1].sector == "central" and alerts[3].sector == "west")

local report = {alerts = alerts, password = "example", station = "north"}
report.previous = report
local formatted = inspect(report, {
  process = function(value, path)
    if path[#path] ~= "password" then
      return value
    end
  end,
})
assert(formatted:find("<table 1>", 1, true))
assert(not formatted:find("password", 1, true))
assert(not formatted:find("example", 1, true))
io.write(formatted, "\n")

local telemetry = require("telemetry")
local samples = {3, 5, 7}
print(("Lua sample total: %d"):format(telemetry.total(samples)))

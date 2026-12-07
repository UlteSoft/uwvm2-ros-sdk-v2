local obs = require("uwrosv2/platform/boston_dynamics/observation")
local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end
local function check(data)
    assert(eq(obs.project_bytes(data, #data, 0, 0, 3), {0, 0, 0, 191}))
    assert(obs.project_bytes(data, #data - 1, 0, 0, 3) == nil)
    assert(eq(obs.project_bytes(data, #data, 0, 0, 4), {0, 0, 160, 63}))
    assert(obs.project_bytes(data, #data - 1, 0, 0, 4) == nil)
    assert(eq(obs.project_bytes(data, #data, 0, 0, 5), {0, 0, 64, 63}))
    assert(obs.project_bytes(data, #data - 1, 0, 0, 5) == nil)
end
check(obs.SAMPLE_FRAME)

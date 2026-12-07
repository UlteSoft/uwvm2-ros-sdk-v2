local obs = require("uwrosv2/platform/booster/observation")
local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end
local function check(data)
    assert(eq(obs.project_bytes(data, #data, 1, 0, 1), {0, 0, 128, 62}))
    assert(obs.project_bytes(data, #data - 1, 1, 0, 1) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 1, 1), {0, 0, 192, 191}))
    assert(obs.project_bytes(data, #data - 1, 1, 1, 1) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 2, 1), {0, 0, 28, 65}))
    assert(obs.project_bytes(data, #data - 1, 1, 2, 1) == nil)
end
check(obs.SAMPLE_FRAME)
check({0, 0, 0, 0, 0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 28, 0, 0, 0, 0, 0, 0})

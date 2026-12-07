local obs = require("uwrosv2/platform/deep_robotics/observation")
local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end
local function check(data)
    assert(eq(obs.project_bytes(data, #data, 1, 0, 0), {0, 0, 128, 62}))
    assert(obs.project_bytes(data, #data - 1, 1, 0, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 2, 0), {0, 0, 64, 191}))
    assert(obs.project_bytes(data, #data - 1, 1, 2, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 5, 0), {0, 0, 192, 63}))
    assert(obs.project_bytes(data, #data - 1, 1, 5, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 8, 0), {0, 0, 24, 65}))
    assert(obs.project_bytes(data, #data - 1, 1, 8, 0) == nil)
end
check(obs.SAMPLE_FRAME)
check({0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 191, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 24, 0, 0})

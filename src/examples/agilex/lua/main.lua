local obs = require("uwrosv2/platform/agilex/observation")
local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end
local function check(data)
    assert(eq(obs.project_bytes(data, #data, 0, 0, 0), {0, 0, 0, 0, 0, 96, 82, 64}))
    assert(obs.project_bytes(data, #data - 1, 0, 0, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 0, 2, 0), {0, 0, 0, 0, 0, 32, 72, 64}))
    assert(obs.project_bytes(data, #data - 1, 0, 2, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 0, 3, 0), {0, 0, 0, 0, 0, 0, 248, 191}))
    assert(obs.project_bytes(data, #data - 1, 0, 3, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 0, 5, 0), {2}))
    assert(obs.project_bytes(data, #data - 1, 0, 5, 0) == nil)
end
check(obs.SAMPLE_FRAME)

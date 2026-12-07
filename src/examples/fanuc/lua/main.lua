local obs = require("uwrosv2/platform/fanuc/observation")
local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end
local function check(data)
    assert(eq(obs.project_bytes(data, #data, 1, 0, 0), {0, 0, 32, 192}))
    assert(obs.project_bytes(data, #data - 1, 1, 0, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 2, 0), {0, 0, 4, 65}))
    assert(obs.project_bytes(data, #data - 1, 1, 2, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 5, 0), {0, 0, 0, 190}))
    assert(obs.project_bytes(data, #data - 1, 1, 5, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 6, 0), {2, 0, 0, 0}))
    assert(obs.project_bytes(data, #data - 1, 1, 6, 0) == nil)
end
check(obs.SAMPLE_FRAME)
check({0, 0, 0, 0, 192, 32, 0, 0, 0, 0, 0, 0, 65, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 0, 0, 0, 0, 0, 0, 2})

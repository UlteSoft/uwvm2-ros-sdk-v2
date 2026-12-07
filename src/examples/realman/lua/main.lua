local obs = require("uwrosv2/platform/realman/observation")
local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end
local function check(data)
    assert(eq(obs.project_bytes(data, #data, 1, 0, 1), {2, 1}))
    assert(obs.project_bytes(data, #data - 1, 1, 0, 1) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 1, 0), {2}))
    assert(obs.project_bytes(data, #data - 1, 1, 1, 0) == nil)
end
check(obs.SAMPLE_FRAME)
check({0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 2, 2})

local obs = require("uwrosv2/platform/limx/observation")
local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end
local function check(data)
    assert(eq(obs.project_bytes(data, #data, 0, 4, 0), {0, 0, 0, 0, 0, 0, 228, 63}))
    assert(obs.project_bytes(data, #data - 1, 0, 4, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 0, 0, 0), {12, 2, 0, 0}))
    assert(obs.project_bytes(data, #data - 1, 0, 0, 0) == nil)
end
check(obs.SAMPLE_FRAME)

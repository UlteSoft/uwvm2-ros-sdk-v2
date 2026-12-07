local obs = require("uwrosv2/platform/nvidia/observation")
local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end
local function check(data)
    assert(eq(obs.project_bytes(data, #data, 1, 3, 0), {120, 86, 52, 18}))
    assert(obs.project_bytes(data, #data - 1, 1, 3, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 4, 0), {177, 203, 116, 0}))
    assert(obs.project_bytes(data, #data - 1, 1, 4, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 5, 0), {5, 0, 0, 0, 1, 0, 0, 0}))
    assert(obs.project_bytes(data, #data - 1, 1, 5, 0) == nil)
end
check(obs.SAMPLE_FRAME)
check({0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 18, 52, 86, 120, 0, 116, 203, 177, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 5})

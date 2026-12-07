local obs = require("uwrosv2/platform/unitree/observation")
local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end
local function check(data)
    assert(eq(obs.project_bytes(data, #data, 1, 3, 0), {85}))
    assert(obs.project_bytes(data, #data - 1, 1, 3, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 4, 0), {30, 251, 255, 255}))
    assert(obs.project_bytes(data, #data - 1, 1, 4, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 5, 0), {42, 0}))
    assert(obs.project_bytes(data, #data - 1, 1, 5, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 8, 1), {140, 15}))
    assert(obs.project_bytes(data, #data - 1, 1, 8, 1) == nil)
end
check(obs.SAMPLE_FRAME)
check({0, 0, 0, 0, 0, 0, 0, 85, 255, 255, 251, 30, 0, 42, 0, 0, 0, 0, 0, 0, 15, 140, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0})

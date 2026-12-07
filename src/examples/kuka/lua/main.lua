local obs = require("uwrosv2/platform/kuka/observation")
local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end
local function check(data)
    assert(eq(obs.project_bytes(data, #data, 1, 1, 0), {2}))
    assert(obs.project_bytes(data, #data - 1, 1, 1, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 2, 0), {1}))
    assert(obs.project_bytes(data, #data - 1, 1, 2, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 4, 0), {0}))
    assert(obs.project_bytes(data, #data - 1, 1, 4, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 7, 0), {3}))
    assert(obs.project_bytes(data, #data - 1, 1, 7, 0) == nil)
end
check(obs.SAMPLE_FRAME)
check({0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0})

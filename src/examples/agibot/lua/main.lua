local obs = require("uwrosv2/platform/agibot/observation")
local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end
local function check(data)
    assert(eq(obs.project_bytes(data, #data, 1, 1, 0), {0, 0, 0, 0, 0, 0, 224, 63}))
    assert(obs.project_bytes(data, #data - 1, 1, 1, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 2, 0), {0, 0, 0, 0, 0, 0, 208, 191}))
    assert(obs.project_bytes(data, #data - 1, 1, 2, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 3, 0), {0, 0, 0, 0, 0, 0, 252, 63}))
    assert(obs.project_bytes(data, #data - 1, 1, 3, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 1, 4, 0), {1, 1}))
    assert(obs.project_bytes(data, #data - 1, 1, 4, 0) == nil)
end
check(obs.SAMPLE_FRAME)
check({0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0, 63, 252, 0, 0, 0, 0, 0, 0, 1, 1})

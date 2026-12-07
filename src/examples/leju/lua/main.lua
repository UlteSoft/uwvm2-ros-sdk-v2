local obs = require("uwrosv2/platform/leju/observation")
local function eq(a, b) if not a or #a ~= #b then return false end for i=1,#a do if a[i]~=b[i] then return false end end return true end
local function check(data)
    assert(eq(obs.project_bytes(data, #data, 0, 1, 0), {110, 190, 0, 0}))
    assert(obs.project_bytes(data, #data - 1, 0, 1, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 0, 2, 0), {204, 247, 255, 255}))
    assert(obs.project_bytes(data, #data - 1, 0, 2, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 0, 5, 0), {65}))
    assert(obs.project_bytes(data, #data - 1, 0, 5, 0) == nil)
    assert(eq(obs.project_bytes(data, #data, 0, 8, 1), {253, 255}))
    assert(obs.project_bytes(data, #data - 1, 0, 8, 1) == nil)
end
check(obs.SAMPLE_FRAME)

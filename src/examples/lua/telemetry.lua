local function total(samples)
    local sum = 0
    for _, value in ipairs(samples) do sum = sum + value end
    return sum
end

return {total = total}

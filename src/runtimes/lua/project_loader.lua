local files, entry = ...
local system_loadfile, system_dofile = loadfile, dofile
local compile_chunk = load
local function normalize(path)
    if type(path) ~= "string" or path:sub(1, 1) == "/" then return end
    local parts = {}
    for part in path:gmatch("[^/]+") do
        if part == ".." then
            if #parts == 0 then return end
            parts[#parts] = nil
        elseif part ~= "." then
            parts[#parts + 1] = part
        end
    end
    return table.concat(parts, "/")
end

local function compile(path, mode, ...)
    local source = files[path]
    if source:sub(1, 3) == "\239\187\191" then source = source:sub(4) end
    if source:sub(1, 1) == "#" then
        local nl = source:find("\n", 1, true)
        local rest = nl and source:sub(nl + 1) or ""
        source = rest:sub(1, 1) == "\27" and rest or "\n" .. rest
    end
    return compile_chunk(source, "@" .. path, mode, ...)
end

function loadfile(path, mode, ...)
    local name = normalize(path)
    if name and files[name] ~= nil then return compile(name, mode, ...) end
    return system_loadfile(path, mode, ...)
end

function dofile(path)
    local name = normalize(path)
    if name and files[name] ~= nil then return assert(compile(name))() end
    return system_dofile(path)
end

-- Keep preload first and project modules ahead of external path searchers.
table.insert(package.searchers, 2, function(name)
    local stem = name:gsub("%.", "/")
    for template in package.path:gmatch("[^;]+") do
        local path = normalize((template:gsub("%?", function() return stem end)))
        if path and files[path] ~= nil then return assert(compile(path)), path end
    end
    return "no embedded Lua module '" .. name .. "'"
end)

arg[0] = entry
return assert(compile(entry))(table.unpack(arg, 1, #arg))

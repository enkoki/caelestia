local hypr = os.getenv("HOME") .. "/.config/hypr"
local scheme_lua = hypr .. "/scheme/current.lua"
local scheme_conf = hypr .. "/scheme/current.conf"
local fallback_path = hypr .. "/scheme/default.conf"

local function load_colours_conf(path)
    local colours = {}
    local ok = pcall(function()
        for line in io.lines(path) do
            local name, value = line:match("^%s*%$([%w_]+)%s*=%s*([^%s#]+)")
            if name then
                colours[name] = value
            end
        end
    end)
    if not ok then
        return nil
    end
    return colours
end

local function load_colours_lua(path)
    local chunk, err = loadfile(path)
    if not chunk then
        return nil, err
    end
    local ok, result = pcall(chunk)
    if not ok or type(result) ~= "table" then
        return nil
    end
    local colours = {}
    for k, v in pairs(result) do
        if type(k) == "string" and type(v) == "string" then
            colours[k] = v
        end
    end
    return colours
end

-- Prefer current.lua (what Caelestia writes from wallpaper); fall back to .conf.
local colours = load_colours_lua(scheme_lua)
if not colours or not colours.primary then
    colours = load_colours_conf(scheme_conf)
end
if not colours or not colours.primary then
    colours = load_colours_conf(fallback_path) or {}
end

local function hex(name, default)
    local value = colours[name]
    if type(value) == "string" and #value > 0 then
        return value
    end
    return default
end

surface = hex("surface", "121414")
surfaceContainer = hex("surfaceContainer", "1e2021")
onPrimary = hex("onPrimary", "15343e")
shadowColour = "rgba(" .. surface .. "d4)"
-- Fallbacks only used if scheme files are missing; live colours come from wallpaper scheme.
activeWindowBorderColour = "rgba(" .. hex("primary", "f5b6c1") .. "e6)"
inactiveWindowBorderColour = "rgba(" .. hex("onSurfaceVariant", "bba6a9") .. "11)"
primaryd4 = hex("primary", "f5b6c1") .. "d4"
outlined4 = hex("outline", "837173") .. "d4"
secondaryd4 = hex("secondary", hex("primary", "f5b6c1")) .. "d4"

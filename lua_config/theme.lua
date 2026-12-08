local hypr = os.getenv("HOME") .. "/.config/hypr"
local scheme_path = hypr .. "/scheme/current.conf"
local fallback_path = hypr .. "/scheme/default.conf"

local function load_colours(path)
    local colours = {}
    local ok, err = pcall(function()
        for line in io.lines(path) do
            local name, value = line:match("^%s*%$([%w_]+)%s*=%s*([^%s#]+)")
            if name then
                colours[name] = value
            end
        end
    end)
    if not ok then
        return nil, err
    end
    return colours
end

local colours = load_colours(scheme_path)
if not colours or not colours.primary then
    colours = load_colours(fallback_path) or {}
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
activeWindowBorderColour = "rgba(" .. hex("primary", "accbd8") .. "e6)"
inactiveWindowBorderColour = "rgba(" .. hex("onSurfaceVariant", "c1c7ca") .. "11)"
primaryd4 = hex("primary", "accbd8") .. "d4"
outlined4 = hex("outline", "8c9295") .. "d4"
secondaryd4 = hex("secondary", hex("primary", "accbd8")) .. "d4"

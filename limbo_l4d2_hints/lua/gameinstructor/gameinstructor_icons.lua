local file_Find = file.Find
local string_gsub = string.gsub

GIIcons = GIIcons or {}

function AddGIIcons()
    GIIcons = {}
    local files = file_Find("materials/gi_icons/*.png", "GAME") or {}
    for _, fileName in ipairs(files) do
        local name = string_gsub(fileName, "%.png$", "")
        -- The server only needs the icon's existence; clients create the material.
        GIIcons[name] = CLIENT and Material("gi_icons/" .. fileName) or true
    end
    if table.IsEmpty(GIIcons) then
        print("[Limbo Hints] No Game Instructor icons found in materials/gi_icons/.")
    end
end

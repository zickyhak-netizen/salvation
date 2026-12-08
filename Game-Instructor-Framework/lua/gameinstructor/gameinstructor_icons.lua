local file_Find = file.Find
local string_gsub = string.gsub
local ipairs = ipairs

print("[Game Instructor [ICONS]] Loaded.")

GIIcons = GIIcons or {}

function AddGIIcons()
    local files = file_Find("materials/gi_icons/*.png", "GAME")
    for _, fileName in ipairs(files or {}) do
        local variableName = string_gsub(fileName, "%.png$", "")
        GIIcons[variableName] = Material("gi_icons/" .. fileName)
        print("[GIF Content Manager] Icon (" .. variableName .. ") has been loaded.")
    end
end

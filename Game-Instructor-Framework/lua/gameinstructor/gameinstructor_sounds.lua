local file_Find = file.Find
local string_gsub = string.gsub
local ipairs = ipairs

print("[Game Instructor [SOUNDS]] Loaded.")

GISounds = GISounds or {}

function AddGISounds()
    local mp3Files = file_Find("sound/gi_sounds/*.mp3", "GAME") or {}
    for _, fileName in ipairs(mp3Files) do
        local variableName = string_gsub(fileName, "%.mp3$", "")
        GISounds[variableName] = "gi_sounds/" .. fileName
        print("[GIF Content Manager] Sound (" .. variableName .. ") has been loaded.")
    end

    local wavFiles = file_Find("sound/gi_sounds/*.wav", "GAME") or {}
    for _, fileName in ipairs(wavFiles) do
        local variableName = string_gsub(fileName, "%.wav$", "")
        GISounds[variableName] = "gi_sounds/" .. fileName
        print("[GIF Content Manager] Sound (" .. variableName .. ") has been loaded.")
    end
end

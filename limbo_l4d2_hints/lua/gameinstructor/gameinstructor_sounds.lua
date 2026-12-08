local file_Find = file.Find
local string_gsub = string.gsub

GISounds = GISounds or {}

function AddGISounds()
    GISounds = {}
    for _, ext in ipairs({"mp3", "wav"}) do
        local files = file_Find("sound/gi_sounds/*." .. ext, "GAME") or {}
        for _, fileName in ipairs(files) do
            local name = string_gsub(fileName, "%." .. ext .. "$", "")
            GISounds[name] = "gi_sounds/" .. fileName
        end
    end
end

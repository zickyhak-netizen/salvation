print("[Game Instructor [SERVER]] Loaded.")
util.AddNetworkString("GINetwork")

local HintTable = {}

function CreateGIHint(icon, text, ent, snd)
    if not IsValid(ent) or not GIIcons or not GIIcons[icon] or text == nil then return false end
    ent:SetNWString("GIIcon", icon)
    ent:SetNWString("GIText", tostring(text))
    ent:SetNWString("GISound", snd or "")
    return true
end

-- duration is optional. Omit it for persistent world hints.
function CreateGIVectorHint(icon, text, pos, snd, uniqueid, followEnt, duration)
    if not GIIcons or not GIIcons[icon] or text == nil or not isvector(pos) or uniqueid == nil then return false end
    HintTable[uniqueid] = {
        position = pos, icontype = icon, hinttext = tostring(text),
        hintsound = snd, followEnt = IsValid(followEnt) and followEnt or nil,
        expiresAt = duration and (CurTime() + math.max(0, tonumber(duration) or 0)) or nil
    }
    return true
end

function RemoveGIHint(ent)
    if not IsValid(ent) then return end
    ent:SetNWString("GIIcon", "")
    ent:SetNWString("GIText", "")
    ent:SetNWString("GISound", "")
    HintTable[ent:GetCreationID()] = nil
end

function RemoveGIVectorHint(uniqueid)
    if uniqueid ~= nil then HintTable[uniqueid] = nil end
end

local function GatherHints()
    local result = {}
    for id, hint in pairs(HintTable) do
        if hint.expiresAt and CurTime() >= hint.expiresAt then
            HintTable[id] = nil
        else
            local pos = hint.position
            if IsValid(hint.followEnt) then pos = hint.followEnt:WorldSpaceCenter() end
            result[id] = {
                position = pos, icontype = hint.icontype,
                hinttext = hint.hinttext, hintsound = hint.hintsound
            }
        end
    end
    for _, ent in ipairs(ents.GetAll()) do
        if IsValid(ent) then
            local icon = ent:GetNWString("GIIcon", "")
            if GIIcons and GIIcons[icon] then
                result[ent:GetCreationID()] = {
                    position = ent:WorldSpaceCenter(),
                    icontype = icon,
                    hinttext = ent:GetNWString("GIText", ""),
                    hintsound = ent:GetNWString("GISound", "")
                }
            end
        end
    end
    return result
end

hook.Add("Tick", "LimboHints_SendHintData", function()
    net.Start("GINetwork")
    net.WriteTable(GatherHints())
    net.Broadcast()
end)

hook.Add("PreCleanupMap", "LimboHints_ClearOnCleanup", function() HintTable = {} end)
hook.Add("EntityRemoved", "LimboHints_RemoveEntity", function(ent)
    if IsValid(ent) then HintTable[ent:GetCreationID()] = nil end
end)

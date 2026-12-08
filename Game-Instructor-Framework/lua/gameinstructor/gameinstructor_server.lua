print("[Game Instructor [SERVER]] Loaded.")

util.AddNetworkString("GINetwork")

include("gameinstructor/gameinstructor_icons.lua")
include("gameinstructor/gameinstructor_sounds.lua")

hook.Add("Initialize", "LoadGIContentServer", function()
    AddGIIcons()
    AddGISounds()
end)

local HintTable = {}

function CreateGIHint(icon, text, ent, snd)
    if not IsValid(ent) or not GIIcons or not GIIcons[icon] or text == nil then
        print("[Game Instructor [SERVER]] Invalid entity hint.")
        return false
    end

    ent:SetNWString("GIIcon", icon)
    ent:SetNWString("GIText", tostring(text))
    ent:SetNWString("GISound", snd or "")
    return true
end

function CreateGIVectorHint(icon, text, pos, snd, uniqueid)
    if not GIIcons or not GIIcons[icon] or text == nil or not isvector(pos) or uniqueid == nil then
        print("[Game Instructor [SERVER]] Invalid vector hint.")
        return false
    end

    HintTable[uniqueid] = {
        position = pos,
        icontype = icon,
        hinttext = tostring(text),
        hintsound = snd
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
    local result = table.Copy(HintTable)

    for _, ent in ipairs(ents.GetAll()) do
        if IsValid(ent) then
            local iconKey = ent:GetNWString("GIIcon", "")
            if GIIcons and GIIcons[iconKey] then
                result[ent:GetCreationID()] = {
                    position = ent:WorldSpaceCenter(),
                    icontype = iconKey,
                    hinttext = ent:GetNWString("GIText", ""),
                    hintsound = ent:GetNWString("GISound", "")
                }
            end
        end
    end

    return result
end

local function SendHintToClients()
    net.Start("GINetwork")
    net.WriteTable(GatherHints())
    net.Broadcast()
end

hook.Add("Tick", "UpdateHintDataHook", SendHintToClients)
hook.Add("PreCleanupMap", "RemoveHintsOnCleaningMap", function() HintTable = {} end)
hook.Add("EntityRemoved", "RemoveHintsOnEntityRemoved", function(ent)
    if IsValid(ent) then HintTable[ent:GetCreationID()] = nil end
end)

concommand.Add("GIF_reload_server_content", function()
    AddGIIcons()
    AddGISounds()
end)

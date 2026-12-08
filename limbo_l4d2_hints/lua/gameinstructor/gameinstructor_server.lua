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
function CreateGIVectorHint(icon, text, pos, snd, uniqueid, followEnt, duration, maxDistance)
    if not GIIcons or not GIIcons[icon] or text == nil or not isvector(pos) or uniqueid == nil then return false end
    HintTable[uniqueid] = {
        position = pos, icontype = icon, hinttext = tostring(text),
        hintsound = snd, followEnt = IsValid(followEnt) and followEnt or nil,
        expiresAt = duration and (CurTime() + math.max(0, tonumber(duration) or 0)) or nil,
        maxDistance = tonumber(maxDistance)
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

local function GatherHints(recipient)
    local result = {}
    local recipientPos = IsValid(recipient) and recipient:GetPos() or nil
    for id, hint in pairs(HintTable) do
        if hint.expiresAt and CurTime() >= hint.expiresAt then
            HintTable[id] = nil
        else
            local pos = hint.position
            if hint.followEnt ~= nil then
                if not IsValid(hint.followEnt) then
                    HintTable[id] = nil
                    continue
                end
                pos = hint.followEnt:WorldSpaceCenter()
            end
            if not hint.maxDistance or not recipientPos
                or recipientPos:DistToSqr(pos) <= hint.maxDistance * hint.maxDistance then
                result[id] = {
                    position = pos, icontype = hint.icontype,
                    hinttext = hint.hinttext, hintsound = hint.hintsound
                }
            end
        end
    end
    for _, ent in ipairs(ents.GetAll()) do
        if IsValid(ent) then
            local icon = ent:GetNWString("GIIcon", "")
            if GIIcons and GIIcons[icon] then
                local pos = ent:WorldSpaceCenter()
                if not recipientPos or recipientPos:DistToSqr(pos) <= 1600 * 1600 then
                    result[ent:GetCreationID()] = {
                        position = pos,
                        icontype = icon,
                        hinttext = ent:GetNWString("GIText", ""),
                        hintsound = ent:GetNWString("GISound", "")
                    }
                end
            end
        end
    end
    return result
end

hook.Add("Tick", "LimboHints_SendHintData", function()
    for _, ply in ipairs(player.GetAll()) do
        if IsValid(ply) then
            net.Start("GINetwork")
            net.WriteTable(GatherHints(ply))
            net.Send(ply)
        end
    end
end)

hook.Add("PreCleanupMap", "LimboHints_ClearOnCleanup", function() HintTable = {} end)
hook.Add("EntityRemoved", "LimboHints_RemoveEntity", function(ent)
    if IsValid(ent) then HintTable[ent:GetCreationID()] = nil end
end)

-- Optional Limbo contextual hints. This file lives in its own addon.
if not SERVER then return end

local MAX_WEAPON_HINTS = 10
local WEAPON_RANGE = 1000
local TEAMMATE_RANGE = 1600
local DOOR_RANGE = 450
local activeHints = {}

local DOOR_CLASSES = {
    prop_door_rotating = true,
    func_door = true,
    func_door_rotating = true
}

local function IsDowned(ply)
    if not IsValid(ply) or not ply:IsPlayer() or not ply:Alive() then return false end
    local org = ply.organism
    if not istable(org) then return false end
    return org.otrub == true
        or (tonumber(org.consciousness) ~= nil and tonumber(org.consciousness) <= 0.4)
        or (org.lleg == 1 and org.rleg == 1)
end

local function NearestLivingDistanceSqr(pos, players, excluded)
    local nearest
    for _, ply in ipairs(players) do
        if ply ~= excluded and IsValid(ply) and ply:Alive() and not IsDowned(ply) then
            local dist = ply:GetPos():DistToSqr(pos)
            if not nearest or dist < nearest then nearest = dist end
        end
    end
    return nearest
end

local function IsDroppedWeapon(ent)
    local isWeapon = ent.IsWeapon and ent:IsWeapon() or false
    if not isWeapon and string.StartWith(ent:GetClass(), "weapon_") then isWeapon = true end
    if not isWeapon then return false end
    local owner = ent.GetOwner and ent:GetOwner() or nil
    return not (IsValid(owner) and owner:IsPlayer())
end

local function WeaponName(ent)
    local name = ent.PrintName
    if (type(name) ~= "string" or name == "") and ent.GetPrintName then name = ent:GetPrintName() end
    if type(name) ~= "string" or name == "" then name = ent:GetClass() end
    return string.sub(string.gsub(name, "[%c]", ""), 1, 42)
end

local function ReadDoorValue(ent, key)
    local value = ent:GetInternalVariable(key)
    if value == nil and ent.GetSaveTable then
        local save = ent:GetSaveTable()
        if istable(save) then value = save[key] end
    end
    return value
end

local function DoorIsLocked(ent)
    local locked = ReadDoorValue(ent, "m_bLocked")
    return locked == true or tonumber(locked) == 1
        or (ent.GetNWBool and ent:GetNWBool("locked", false) == true)
end

local function DoorIsOpenOrMovingOpen(ent)
    local class = ent:GetClass()
    if class == "func_door" then
        -- Toggle-door states: top=0, bottom=1, going up=2, going down=3.
        local state = tonumber(ReadDoorValue(ent, "m_toggle_state"))
        return state == 0 or state == 2
    end

    -- Rotating doors expose CLOSED=0, OPENING=1, OPEN=2, CLOSING=3.
    local state = tonumber(ReadDoorValue(ent, "m_eDoorState"))
    return state == 1 or state == 2
end

local function FindIcon(names, fallback)
    if not GIIcons then return fallback end
    for _, name in ipairs(names) do
        if GIIcons[name] then return name end
    end
    return fallback and GIIcons[fallback] and fallback or nil
end

local function AppearanceName(ply)
    local name = ply:GetNWString("PlayerName", "")
    if name == "" and istable(ply.CurAppearance) then
        name = tostring(ply.CurAppearance.AName or "")
    end
    if name == "" then name = ply:Nick() end
    return string.sub(string.gsub(name, "[%c]", ""), 1, 32)
end

local function AddFrameworkHint(id, text, pos, icon, followEnt)
    if not isfunction(CreateGIVectorHint) or not icon then return false end
    local ok = CreateGIVectorHint(icon, text, pos, nil, id, followEnt)
    if ok then activeHints[id] = true end
    return ok == true
end

local function UpdateHints()
    if not isfunction(CreateGIVectorHint) then return end
    local helpIcon = FindIcon({"bulb", "lightbulb"}, "bulb")
    local gunIcon = FindIcon({"gun", "weapon", "pistol", "firearm"}, helpIcon)
    local doorIcon = FindIcon({"door", "door_open", "use"}, helpIcon)
    if not helpIcon then return end

    local players = player.GetAll()
    local current = {}

    for _, ply in ipairs(players) do
        if IsDowned(ply) then
            local pos = ply:WorldSpaceCenter()
            local dist = NearestLivingDistanceSqr(pos, players, ply)
            if dist and dist <= TEAMMATE_RANGE * TEAMMATE_RANGE then
                local id = "limbo_rescue_" .. ply:EntIndex()
                if AddFrameworkHint(id, AppearanceName(ply) .. " is downed!", pos, helpIcon, ply) then current[id] = true end
            end
        end
    end

    for _, ent in ipairs(ents.GetAll()) do
        if IsValid(ent) and DOOR_CLASSES[ent:GetClass()] and not DoorIsLocked(ent) and not DoorIsOpenOrMovingOpen(ent) then
            local pos = ent:WorldSpaceCenter()
            local dist = NearestLivingDistanceSqr(pos, players)
            if dist and dist <= DOOR_RANGE * DOOR_RANGE then
                local id = "limbo_door_" .. ent:EntIndex()
                if AddFrameworkHint(id, "[E] TO OPEN", pos, doorIcon, ent) then current[id] = true end
            end
        end
    end

    local weapons = {}
    for _, ent in ipairs(ents.GetAll()) do
        if IsValid(ent) and IsDroppedWeapon(ent) then
            local pos = ent:WorldSpaceCenter()
            local dist = NearestLivingDistanceSqr(pos, players)
            if dist and dist <= WEAPON_RANGE * WEAPON_RANGE then
                weapons[#weapons + 1] = {ent = ent, pos = pos, dist = dist}
            end
        end
    end
    table.sort(weapons, function(a, b) return a.dist < b.dist end)

    for i = 1, math.min(#weapons, MAX_WEAPON_HINTS) do
        local item = weapons[i]
        local id = "limbo_pickup_" .. item.ent:EntIndex()
        if AddFrameworkHint(id, "PICK UP: " .. WeaponName(item.ent), item.pos, gunIcon, item.ent) then current[id] = true end
    end

    for id in pairs(activeHints) do
        if not current[id] then RemoveGIVectorHint(id) end
    end
    activeHints = current
end


-- Remove a pickup marker as soon as the game confirms the weapon was collected.
local function ClearWeaponHint(wep)
    if not IsValid(wep) then return end
    local id = "limbo_pickup_" .. wep:EntIndex()
    if activeHints[id] then
        RemoveGIVectorHint(id)
        activeHints[id] = nil
    end
end

hook.Add("WeaponEquip", "LimboHints_ClearPickedUpWeapon", function(wep, ply)
    ClearWeaponHint(wep)
end)

hook.Add("PlayerCanPickupWeapon", "LimboHints_ClearWeaponOnPickupAttempt", function(ply, wep)
    if IsValid(ply) and IsValid(wep) then
        ClearWeaponHint(wep)
    end
end)

local function StartLimboGIHints()
    timer.Remove("LimboL4D2_ContextHints")
    timer.Create("LimboL4D2_ContextHints", 0.05, 0, UpdateHints)
    timer.Simple(1, UpdateHints)
end

hook.Add("InitPostEntity", "LimboL4D2_ContextHints_Init", StartLimboGIHints)
hook.Add("Initialize", "LimboL4D2_ContextHints_Initialize", function()
    timer.Simple(2, StartLimboGIHints)
end)

concommand.Add("limbo_l4d2_gi_status", function()
    print("[Limbo L4D2 Hints] Separate addon integration active")
    print("[Limbo L4D2 Hints] Update timer:", timer.Exists("LimboL4D2_ContextHints"))
    print("[Limbo L4D2 Hints] Active hints:", table.Count(activeHints))
end)

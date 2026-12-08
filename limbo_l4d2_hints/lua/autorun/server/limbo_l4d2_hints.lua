-- Optional Limbo contextual hints. This file lives in its own addon.
if not SERVER then return end

local MAX_PICKUP_HINTS = 12
local PICKUP_RANGE = 650
local TEAMMATE_RANGE = 1600
local INTERACT_RANGE = 450
local activeHints = {}
local pickedUpWeapons = setmetatable({}, {__mode = "k"})

local DOOR_CLASSES = {
    prop_door_rotating = true,
    func_door = true,
    func_door_rotating = true
}

local BUTTON_CLASSES = {
    func_button = true,
    func_rot_button = true,
    prop_button = true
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

local function CleanText(value, maxLength)
    value = tostring(value or "")
    value = string.gsub(value, "[%c]", "")
    return string.sub(value, 1, maxLength or 42)
end

local function AppearanceName(ply)
    local name = ply:GetNWString("PlayerName", "")
    if name == "" and istable(ply.CurAppearance) then
        name = tostring(ply.CurAppearance.AName or "")
    end
    if name == "" then name = ply:Nick() end
    return CleanText(name, 32)
end

local function FindIcon(name)
    return GIIcons and GIIcons[name] and name or nil
end

local function AddFrameworkHint(id, text, pos, icon, followEnt, maxDistance)
    if not isfunction(CreateGIVectorHint) or not FindIcon(icon) then return false end
    local ok = CreateGIVectorHint(icon, text, pos, nil, id, followEnt, nil, maxDistance)
    if ok then activeHints[id] = true end
    return ok == true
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
        local state = tonumber(ReadDoorValue(ent, "m_toggle_state"))
        return state == 0 or state == 2
    end
    local state = tonumber(ReadDoorValue(ent, "m_eDoorState"))
    return state == 1 or state == 2
end

local function EntitySearchText(ent)
    local class = ent:GetClass() or ""
    local model = ent:GetModel() or ""
    local printName = ent.PrintName or ""
    if printName == "" and ent.GetPrintName then printName = ent:GetPrintName() or "" end
    return string.lower(class .. " " .. model .. " " .. tostring(printName))
end

local function IsPlayerOwned(ent)
    local owner = ent.GetOwner and ent:GetOwner() or nil
    return IsValid(owner) and owner:IsPlayer()
end

local function GetPickupHint(ent)
    if not IsValid(ent) or IsPlayerOwned(ent) or pickedUpWeapons[ent] then return nil end
    local class = string.lower(ent:GetClass() or "")
    local search = EntitySearchText(ent)
    local model = string.lower(ent:GetModel() or "")

    -- Chudmorse / Z-City thrown entities and held SWEPs.
    if class == "ent_hg_molotov" or string.find(search, "molotov", 1, true) then
        return "molotov", "PICK UP: MOLOTOV"
    end

    if class == "ent_hg_grenade" or string.find(class, "ent_hg_grenade", 1, true)
        or string.find(class, "weapon_hg_grenade", 1, true)
        or string.find(class, "weapon_hg_f1", 1, true)
        or string.find(class, "weapon_hg_pipebomb", 1, true)
        or string.find(class, "weapon_hg_rgd", 1, true)
        or string.find(search, "grenade", 1, true)
        or string.find(search, "frag", 1, true)
        or string.find(search, "pipebomb", 1, true)
        or string.find(search, "flashbang", 1, true)
        or string.find(search, "smokenade", 1, true)
        or string.find(search, "incendiary", 1, true) then
        return "grenade", "PICK UP: GRENADE"
    end

    if class == "hg_flashlight" or string.find(search, "flashlight", 1, true) then
        return "flashlight", "PICK UP: FLASHLIGHT"
    end

    -- Chudmorse uses ammo_base for loose ammunition boxes, with AmmoType/AmmoCount
    -- stored on the entity rather than an item_ammo class name.
    if class == "ammo_base" or class == "weapon_ammocrate"
        or string.find(class, "ammo", 1, true)
        or string.find(search, "ammo", 1, true) then
        return "ammo", "PICK UP: AMMUNITION"
    end

    -- Large medical supplies first, so medkits/blood bags do not fall into small meds.
    if class == "weapon_medkit_sh" or class == "weapon_bloodbag"
        or string.find(search, "medkit", 1, true)
        or string.find(search, "healthkit", 1, true)
        or string.find(search, "bloodbag", 1, true)
        or string.find(search, "defibrillator", 1, true)
        or string.find(search, "health_large", 1, true) then
        return "health_large", "PICK UP: MEDICAL SUPPLIES"
    end

    -- Chudmorse medicine SWEPs: pills, injectors, needles, and basic dressings.
    if string.find(class, "weapon_", 1, true) and (
        string.find(class, "adrenaline", 1, true)
        or string.find(class, "antidepressant", 1, true)
        or string.find(class, "painkiller", 1, true)
        or string.find(class, "needle", 1, true)
        or string.find(class, "morphine", 1, true)
        or string.find(class, "naloxone", 1, true)
        or string.find(class, "fentanyl", 1, true)
        or string.find(class, "bandage", 1, true)
        or string.find(class, "splint", 1, true)
        or string.find(class, "tourniquet", 1, true)
        or string.find(class, "thiamine", 1, true)
        or string.find(class, "betablock", 1, true)
        or string.find(class, "recovery_pills", 1, true)
        or string.find(class, "antidote", 1, true)
    ) then
        return "health_small", "PICK UP: MEDICINE"
    end

    if string.find(search, "pill", 1, true)
        or string.find(search, "needle", 1, true)
        or string.find(search, "syringe", 1, true)
        or string.find(search, "adrenaline", 1, true)
        or string.find(search, "bandage", 1, true)
        or string.find(search, "splint", 1, true) then
        return "health_small", "PICK UP: MEDICINE"
    end

    local isWeapon = (ent.IsWeapon and ent:IsWeapon()) or string.StartWith(class, "weapon_")
    if isWeapon then
        local weaponName = ent.PrintName
        if (not isstring(weaponName) or weaponName == "") and ent.GetPrintName then
            weaponName = ent:GetPrintName()
        end
        if not isstring(weaponName) or weaponName == "" then weaponName = class end
        return "pistol", "PICK UP: " .. CleanText(weaponName, 42)
    end

    -- Chudmorse ammo/utility pickups can advertise themselves through IsZPickup.
    if ent.IsZPickup == true and string.find(model, "ammo", 1, true) then
        return "ammo", "PICK UP: AMMUNITION"
    end

    if string.find(class, "health", 1, true) then
        return "health_large", "PICK UP: HEALTH"
    end
    return nil
end

local function UpdateHints()
    if not isfunction(CreateGIVectorHint) then return end
    local players = player.GetAll()
    local current = {}

    local helpIcon = FindIcon("help")
    if helpIcon then
        for _, ply in ipairs(players) do
            if IsDowned(ply) then
                local pos = ply:WorldSpaceCenter()
                local dist = NearestLivingDistanceSqr(pos, players, ply)
                if dist and dist <= TEAMMATE_RANGE * TEAMMATE_RANGE then
                    local id = "limbo_rescue_" .. ply:EntIndex()
                    if AddFrameworkHint(id, AppearanceName(ply) .. " is downed!", pos, helpIcon, ply, TEAMMATE_RANGE) then
                        current[id] = true
                    end
                end
            end
        end
    end

    local doorIcon = FindIcon("door")
    local pressIcon = FindIcon("press")
    for _, ent in ipairs(ents.GetAll()) do
        if not IsValid(ent) then continue end
        local class = ent:GetClass()
        local pos = ent:WorldSpaceCenter()
        local dist = NearestLivingDistanceSqr(pos, players)

        if doorIcon and DOOR_CLASSES[class] and not DoorIsLocked(ent) and not DoorIsOpenOrMovingOpen(ent) then
            if dist and dist <= INTERACT_RANGE * INTERACT_RANGE then
                local id = "limbo_door_" .. ent:EntIndex()
                if AddFrameworkHint(id, "[E] TO OPEN", pos, doorIcon, ent, INTERACT_RANGE) then current[id] = true end
            end
        elseif pressIcon and BUTTON_CLASSES[class] then
            if dist and dist <= INTERACT_RANGE * INTERACT_RANGE then
                local id = "limbo_button_" .. ent:EntIndex()
                if AddFrameworkHint(id, "[E] TO PRESS", pos, pressIcon, ent, INTERACT_RANGE) then current[id] = true end
            end
        end
    end

    local pickups = {}
    for _, ent in ipairs(ents.GetAll()) do
        if IsValid(ent) then
            local icon, label = GetPickupHint(ent)
            if icon and FindIcon(icon) then
                local pos = ent:WorldSpaceCenter()
                local dist = NearestLivingDistanceSqr(pos, players)
                if dist and dist <= PICKUP_RANGE * PICKUP_RANGE then
                    pickups[#pickups + 1] = {ent = ent, pos = pos, dist = dist, icon = icon, label = label}
                end
            end
        end
    end
    table.sort(pickups, function(a, b) return a.dist < b.dist end)

    for i = 1, math.min(#pickups, MAX_PICKUP_HINTS) do
        local item = pickups[i]
        local id = "limbo_pickup_" .. item.ent:EntIndex()
        if AddFrameworkHint(id, item.label, item.pos, item.icon, item.ent, PICKUP_RANGE) then current[id] = true end
    end

    for id in pairs(activeHints) do
        if not current[id] then RemoveGIVectorHint(id) end
    end
    activeHints = current
end

local function ClearWeaponHint(wep)
    if not IsValid(wep) then return end
    local id = "limbo_pickup_" .. wep:EntIndex()
    if activeHints[id] then
        RemoveGIVectorHint(id)
        activeHints[id] = nil
    end
end

hook.Add("WeaponEquip", "LimboHints_ClearPickedUpWeapon", function(wep, ply)
    if IsValid(wep) then
        pickedUpWeapons[wep] = true
        ClearWeaponHint(wep)
    end
end)

hook.Add("PlayerDroppedWeapon", "LimboHints_RestoreDroppedWeapon", function(ply, wep)
    if IsValid(wep) then
        pickedUpWeapons[wep] = nil
        timer.Simple(0, function()
            if IsValid(wep) then ClearWeaponHint(wep) end
        end)
    end
end)

hook.Add("PlayerDeath", "LimboHints_DeathNotification", function(victim)
    if not IsValid(victim) or not FindIcon("skull") then return end
    local id = "limbo_death_" .. victim:EntIndex() .. "_" .. math.floor(CurTime() * 1000)
    timer.Simple(0.1, function()
        if not IsValid(victim) then return end
        local ragdoll = victim:GetRagdollEntity()
        local follow = IsValid(ragdoll) and ragdoll or nil
        local pos = follow and follow:WorldSpaceCenter() or victim:WorldSpaceCenter()
        CreateGIVectorHint("skull", AppearanceName(victim) .. " died", pos, nil, id, follow, 3, 2200)
    end)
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

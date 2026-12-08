-- Limbo contextual hints powered by the Game Instructor Framework.
-- The framework owns all hint networking, icons, arrows and HUD drawing.

if not SERVER then return end

local MAX_WEAPON_HINTS = 10
local WEAPON_RANGE = 1400
local TEAMMATE_RANGE = 2400
local activeHints = {}

local function IsDowned(ply)
    if not IsValid(ply) or not ply:IsPlayer() or not ply:Alive() then return false end
    local org = ply.organism
    if not istable(org) then return false end

    return org.otrub == true
        or (tonumber(org.consciousness) ~= nil and tonumber(org.consciousness) <= 0.4)
        or (org.lleg == 1 and org.rleg == 1)
end

local function NearestOtherLivingDistanceSqr(pos, players, excluded)
    local nearest
    for _, ply in ipairs(players) do
        if ply ~= excluded and IsValid(ply) and ply:Alive() and not IsDowned(ply) then
            local dist = ply:GetPos():DistToSqr(pos)
            if not nearest or dist < nearest then nearest = dist end
        end
    end
    return nearest
end

local function NearestLivingDistanceSqr(pos, players)
    local nearest
    for _, ply in ipairs(players) do
        if IsValid(ply) and ply:Alive() and not IsDowned(ply) then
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
    if (type(name) ~= "string" or name == "") and ent.GetPrintName then
        name = ent:GetPrintName()
    end
    if type(name) ~= "string" or name == "" then name = ent:GetClass() end
    return string.sub(string.gsub(name, "[%c]", ""), 1, 42)
end

local DOOR_RANGE = 450

local DOOR_CLASSES = {
    prop_door_rotating = true,
    func_door = true,
    func_door_rotating = true
}

local function IsDoor(ent)
    return IsValid(ent) and DOOR_CLASSES[ent:GetClass()] == true
end

local function DoorIsLocked(ent)
    local locked = ent:GetInternalVariable("m_bLocked")
    if locked == nil and ent.GetSaveTable then
        local save = ent:GetSaveTable()
        locked = istable(save) and save.m_bLocked or nil
    end

    -- Some door entities expose their lock state through a different networked
    -- field. Treat any explicit locked state as locked; unknown means usable.
    if locked == true or locked == 1 then return true end
    if ent.GetNWBool and ent:GetNWBool("locked", false) then return true end
    return false
end

local function DoorIsOpen(ent)
    local state = ent:GetInternalVariable("m_eDoorState")
    if state == nil then state = ent:GetInternalVariable("m_toggle_state") end
    if state == nil and ent.GetSaveTable then
        local save = ent:GetSaveTable()
        if istable(save) then
            state = save.m_eDoorState
            if state == nil then state = save.m_toggle_state end
        end
    end

    -- Source door states: 0 is closed, 1/2 are opening/open, 3 is closing.
    -- Avoid showing "E TO OPEN" while the door is already open or moving open.
    if tonumber(state) == 1 or tonumber(state) == 2 then return true end
    return false
end

local function AddFrameworkHint(id, text, pos)
    if not isfunction(CreateGIVectorHint) then return end
    CreateGIVectorHint("bulb", text, pos, nil, id)
    activeHints[id] = true
end

local function UpdateHints()
    if not isfunction(CreateGIVectorHint) then return end

    local players = player.GetAll()
    local current = {}

    for _, ply in ipairs(players) do
        if IsDowned(ply) then
            local pos = ply:WorldSpaceCenter()
            local dist = NearestOtherLivingDistanceSqr(pos, players, ply)
            if dist and dist <= TEAMMATE_RANGE * TEAMMATE_RANGE then
                local id = "limbo_rescue_" .. ply:EntIndex()
                current[id] = true
                AddFrameworkHint(id, "HELP: " .. string.sub(ply:Nick(), 1, 32), pos)
            end
        end
    end

    -- Doors use the same Game Instructor vector-hint system. Locked doors
    -- deliberately receive no hint.
    for _, ent in ipairs(ents.GetAll()) do
        if IsDoor(ent) and not DoorIsLocked(ent) and not DoorIsOpen(ent) then
            local pos = ent:WorldSpaceCenter()
            local dist = NearestLivingDistanceSqr(pos, players)
            if dist and dist <= DOOR_RANGE * DOOR_RANGE then
                local id = "limbo_door_" .. ent:EntIndex()
                current[id] = true
                AddFrameworkHint(id, "[E] TO OPEN", pos)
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
        current[id] = true
        AddFrameworkHint(id, "PICK UP: " .. WeaponName(item.ent), item.pos)
    end

    for id in pairs(activeHints) do
        if not current[id] then RemoveGIVectorHint(id) end
    end
    activeHints = current
end

local function StartLimboGIHints()
    if timer.Exists("LimboL4D2_ContextHints") then timer.Remove("LimboL4D2_ContextHints") end
    timer.Create("LimboL4D2_ContextHints", 0.75, 0, UpdateHints)
    timer.Simple(1, UpdateHints)
end

hook.Add("InitPostEntity", "LimboL4D2_ContextHints_Init", StartLimboGIHints)
hook.Add("Initialize", "LimboL4D2_ContextHints_Initialize", function()
    timer.Simple(2, StartLimboGIHints)
end)

concommand.Add("limbo_l4d2_gi_status", function()
    print("[Limbo L4D2 Hints] Game Instructor Framework integration active")
    print("[Limbo L4D2 Hints] Update timer:", timer.Exists("LimboL4D2_ContextHints"))
    print("[Limbo L4D2 Hints] Active hints:", table.Count(activeHints))
end)

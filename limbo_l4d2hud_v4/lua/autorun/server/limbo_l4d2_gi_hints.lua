-- Limbo L4D2 HUD: Game Instructor Framework integration.
-- Requires the Game Instructor Framework addon (CreateGIVectorHint / RemoveGIVectorHint).
-- This file is safe to leave installed when the framework is absent.

if not SERVER then return end

-- Server-wide switch: when enabled, each client sees only their own health panel.
CreateConVar("limbo_l4d2_self_only", "0", FCVAR_ARCHIVE + FCVAR_REPLICATED,
	"Show only each player's own L4D2 health HUD; hide teammate panels")

local HINT_PREFIX = "limbo_l4d2_"
local MAX_WEAPON_HINTS = 10
local WEAPON_RANGE = 1400
local TEAMMATE_RANGE = 2400
local activeHints = {}

local function IsDowned(ply)
	if not IsValid(ply) or not ply:IsPlayer() then return false end
	local org = ply.organism
	if not istable(org) then return false end

	return org.otrub == true
		or (tonumber(org.consciousness) ~= nil and tonumber(org.consciousness) <= 0.4)
		or (org.lleg == 1 and org.rleg == 1)
end

local function NearestLivingDistanceSqr(pos, players)
	local nearest
	for _, ply in ipairs(players) do
		if IsValid(ply) and ply:Alive() then
			local dist = ply:GetPos():DistToSqr(pos)
			if not nearest or dist < nearest then nearest = dist end
		end
	end
	return nearest
end

local function HintID(kind, ent)
	return HINT_PREFIX .. kind .. "_" .. ent:EntIndex() .. "_" .. ent:GetCreationID()
end

local function ResolveIcon(preferred)
	if not istable(GIIcons) then return nil end
	if GIIcons[preferred] then return preferred end

	-- Framework installs do not all ship the same icon set. Try sensible
	-- filename matches, then fall back to any loaded icon instead of silently
	-- disabling every hint because one expected filename is absent.
	local terms = preferred == "help"
		and {"help", "medic", "health", "rescue", "revive"}
		or {"pickup", "weapon", "ammo", "item", "use"}
	for name in pairs(GIIcons) do
		local lower = string.lower(tostring(name))
		for _, term in ipairs(terms) do
			if string.find(lower, term, 1, true) then return name end
		end
	end
	for name in pairs(GIIcons) do return name end
	return nil
end

local function AddHint(wanted, id, icon, text, pos)
	local resolved = ResolveIcon(icon)
	if not resolved then return end
	CreateGIVectorHint(resolved, text, pos, nil, id)
	wanted[id] = true
end

local function IsDroppedWeapon(ent)
	local class = ent:GetClass()
	local isWeapon = ent.IsWeapon and ent:IsWeapon() or false
	if not isWeapon and string.sub(class, 1, 7) == "weapon_" then
		isWeapon = true
	end
	if not isWeapon then return false end

	local owner = ent.GetOwner and ent:GetOwner() or nil
	return not (IsValid(owner) and owner:IsPlayer())
end

local function WeaponName(ent)
	local name = ent.PrintName
	if (type(name) ~= "string" or name == "") and ent.GetPrintName then
		name = ent:GetPrintName()
	end
	if type(name) ~= "string" or name == "" then
		name = ent:GetClass()
	end

	name = string.gsub(name, "[%c]", "")
	return string.sub(name, 1, 42)
end

local function UpdateHints()
	if type(CreateGIVectorHint) ~= "function" or type(RemoveGIVectorHint) ~= "function" then return end
	if not GIIcons then return end

	local players = player.GetAll()
	if #players == 0 then
		for id in pairs(activeHints) do RemoveGIVectorHint(id) end
		activeHints = {}
		return
	end

	local wanted = {}

	-- Downed players get a moving world-space hint. The framework handles
	-- the screen-edge arrow and icon for us.
	for _, ply in ipairs(players) do
		if IsDowned(ply) then
			local pos = ply:WorldSpaceCenter()
			local dist = NearestLivingDistanceSqr(pos, players)
			if dist and dist <= TEAMMATE_RANGE * TEAMMATE_RANGE then
				AddHint(wanted, HintID("downed", ply), "help",
					"HELP: " .. string.sub(ply:Nick(), 1, 32), pos)
			end
		end
	end

	-- Only advertise the nearest few dropped weapons, so a room full of
	-- props does not turn the screen into a wall of arrows.
	local weapons = {}
	for _, ent in ipairs(ents.GetAll()) do
		if IsValid(ent) and IsDroppedWeapon(ent) then
			local pos = ent:WorldSpaceCenter()
			local dist = NearestLivingDistanceSqr(pos, players)
			if dist and dist <= WEAPON_RANGE * WEAPON_RANGE then
				table.insert(weapons, {ent = ent, pos = pos, dist = dist})
			end
		end
	end

	table.sort(weapons, function(a, b) return a.dist < b.dist end)
	for i = 1, math.min(#weapons, MAX_WEAPON_HINTS) do
		local item = weapons[i]
		local ent = item.ent
		AddHint(wanted, HintID("weapon", ent), "pickup",
			"PICK UP: " .. WeaponName(ent), item.pos)
	end

	for id in pairs(activeHints) do
		if not wanted[id] then RemoveGIVectorHint(id) end
	end
	activeHints = wanted
end

-- Re-scan periodically so moving players and newly spawned/dropped weapons
-- stay attached to the right world position without running work every tick.
timer.Create("LimboL4D2_GameInstructorHints", 0.75, 0, UpdateHints)
hook.Add("InitPostEntity", "LimboL4D2_GameInstructorHints_Init", function()
	timer.Simple(2, UpdateHints)
end)

concommand.Add("limbo_l4d2_gi_status", function()
	local count = 0
	if istable(GIIcons) then for _ in pairs(GIIcons) do count = count + 1 end end
	print("[Limbo L4D2 GI] CreateGIVectorHint:", type(CreateGIVectorHint))
	print("[Limbo L4D2 GI] RemoveGIVectorHint:", type(RemoveGIVectorHint))
	print("[Limbo L4D2 GI] GIIcons:", type(GIIcons), "loaded icons:", count)
	print("[Limbo L4D2 GI] Active hints:", table.Count(activeHints))
end)

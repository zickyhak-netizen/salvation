-- Limbo L4D2 HUD: standalone contextual hints.
-- Does not require Game Instructor Framework or any external icon materials.

if not SERVER then return end

CreateConVar("limbo_l4d2_self_only", "0", FCVAR_ARCHIVE + FCVAR_REPLICATED,
	"Show only each player's own L4D2 health HUD; hide teammate panels")

util.AddNetworkString("LimboL4D2_ContextHints")

local MAX_WEAPON_HINTS = 10
local WEAPON_RANGE = 1400
local TEAMMATE_RANGE = 2400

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
	if not isWeapon and string.StartWith(ent:GetClass(), "weapon_") then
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
	if type(name) ~= "string" or name == "" then name = ent:GetClass() end
	name = string.gsub(name, "[%c]", "")
	return string.sub(name, 1, 42)
end

local function UpdateHints()
	local players = player.GetAll()
	local hints = {}

	for _, ply in ipairs(players) do
		if IsDowned(ply) then
			local pos = ply:WorldSpaceCenter()
			local dist = NearestOtherLivingDistanceSqr(pos, players, ply)
			if dist and dist <= TEAMMATE_RANGE * TEAMMATE_RANGE then
				hints[#hints + 1] = {
					kind = "rescue",
					text = "HELP: " .. string.sub(ply:Nick(), 1, 32),
					pos = pos,
					target = ply:EntIndex(),
					range = TEAMMATE_RANGE
				}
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
		hints[#hints + 1] = {
			kind = "pickup",
			text = "PICK UP: " .. WeaponName(item.ent),
			pos = item.pos,
			range = WEAPON_RANGE
		}
	end

	net.Start("LimboL4D2_ContextHints")
	net.WriteTable(hints)
	net.Broadcast()
end

timer.Create("LimboL4D2_ContextHints", 0.75, 0, UpdateHints)
hook.Add("InitPostEntity", "LimboL4D2_ContextHints_Init", function()
	timer.Simple(2, UpdateHints)
end)

concommand.Add("limbo_l4d2_gi_status", function()
	print("[Limbo L4D2 Hints] Standalone hint system: active")
	print("[Limbo L4D2 Hints] Update timer:", timer.Exists("LimboL4D2_ContextHints"))
end)

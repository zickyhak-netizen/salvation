-- Limbo L4D2 HUD: standalone contextual hint renderer.
-- Receives hints from the server integration and draws them without external addons.

if not CLIENT then return end

local hints = {}

net.Receive("LimboL4D2_ContextHints", function()
	hints = net.ReadTable() or {}
end)

local green = Color(105, 255, 145, 255)
local rescue = Color(135, 255, 155, 255)
local pickup = Color(190, 255, 205, 255)
local panel = Color(5, 14, 8, 220)
local outline = Color(0, 0, 0, 240)

surface.CreateFont("LimboL4D2_Hint", {
	font = "Stubble bold",
	size = 20,
	weight = 800,
	antialias = true,
	outline = true
})

hook.Add("HUDPaint", "LimboL4D2_ContextHints_Draw", function()
	local ply = LocalPlayer()
	if not IsValid(ply) then return end

	local sw, sh = ScrW(), ScrH()
	local cx, cy = sw * 0.5, sh * 0.5
	local edgeRadius = math.min(sw, sh) * 0.37
	local drawn = 0

	for _, hint in ipairs(hints) do
		if drawn >= 12 then break end
		local pos = hint.pos
		if isvector(pos) and (not hint.target or hint.target ~= ply:EntIndex()) then
			local range = tonumber(hint.range) or 2000
			if ply:GetPos():DistToSqr(pos) <= range * range then
					local screen = pos:ToScreen()
					local color = hint.kind == "rescue" and rescue or pickup
					if screen.visible and screen.x >= 8 and screen.x <= sw - 8 and screen.y >= 8 and screen.y <= sh - 8 then
						local label = tostring(hint.text or "INTERACT")
						local tw, th = surface.GetTextSize(label)
						surface.SetFont("LimboL4D2_Hint")
						tw, th = surface.GetTextSize(label)
						local x = math.Clamp(screen.x, 12 + tw * 0.5, sw - 12 - tw * 0.5)
						local y = math.Clamp(screen.y - 34, 12 + th * 0.5, sh - 12 - th * 0.5)
						draw.RoundedBox(4, x - tw * 0.5 - 9, y - th * 0.5 - 5, tw + 18, th + 10, panel)
						draw.SimpleTextOutlined(label, "LimboL4D2_Hint", x, y, color, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, 1, outline)
					else
						local dx, dy = screen.x - cx, screen.y - cy
						if dx == 0 and dy == 0 then dy = -1 end
						local length = math.sqrt(dx * dx + dy * dy)
						dx, dy = dx / length, dy / length
						local x = math.Clamp(cx + dx * edgeRadius, 26, sw - 26)
						local y = math.Clamp(cy + dy * edgeRadius, 26, sh - 26)
						draw.SimpleTextOutlined("▲", "DermaLarge", x, y, color, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, 2, outline)
					end
					drawn = drawn + 1
			end
		end
	end
end)

concommand.Add("limbo_l4d2_hints_status", function()
	print("[Limbo L4D2 Hints] Client renderer loaded")
	print("[Limbo L4D2 Hints] Current hints:", #hints)
end)

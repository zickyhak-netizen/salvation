-- Ensures fonts used by Limbo's weapon selector and radial menu exist.

-- Recreating a font with the same name replaces it with an equivalent definition.
local defined = {}
local function EnsureFont(name, data)
	if defined[name] then return end
	surface.CreateFont(name, data)
	defined[name] = true
end

local base = {font = "Bahnschrift", weight = 1100, antialias = true}
local function F(size, extra)
	local t = table.Copy(base)
	t.size = size
	if extra then for k, v in pairs(extra) do t[k] = v end end
	return t
end

EnsureFont("HomigradFont",       F(ScreenScale(10)))
EnsureFont("HomigradFontMedium", F(ScreenScale(8)))
EnsureFont("HomigradFontBig",    F(ScreenScale(12), {shadow = true}))
EnsureFont("HomigradFontLarge",  F(ScreenScale(15)))
EnsureFont("HomigradFontGigantoNormous", F(ScreenScale(18)))
EnsureFont("HUDHealth",          F(28, {weight = 700}))
EnsureFont("L4D_Pickup",         F(22, {weight = 600}))

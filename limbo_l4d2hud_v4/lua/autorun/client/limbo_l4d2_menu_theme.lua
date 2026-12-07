-- L4D2 radial menu skin. Only sets colors and font on the radial menu.
-- Requires the cl_hud.lua theme hook (hg.radialColors / hg.radialFont); see cl_hud_radial_theme.patch.
-- Options, callbacks, selection logic and controls are not touched.

local presets = {
	l4d2   = {black = "0 0 0 190", option = "12 28 16 205", white = "230 255 235 255", selected = "55 220 105 230", font = "LimboL4D2_Menu"},
	zcity  = {black = "0 0 0 190", option = "12 28 16 205", white = "230 255 235 255", selected = "55 205 95 220", font = "HomigradFont"},
}

local cvEnable  = CreateClientConVar("limbo_l4d2_menu", "1", true, false, "Use the L4D2-style radial menu skin")
local cvPreset  = CreateClientConVar("limbo_l4d2_menu_preset", "l4d2", true, false, "Preset: l4d2 or zcity")
local cvBlack   = CreateClientConVar("limbo_l4d2_menu_bg", "", true, false, "Override background 'r g b a' (blank = preset)")
local cvOption  = CreateClientConVar("limbo_l4d2_menu_option", "", true, false, "Override option fill 'r g b a' (blank = preset)")
local cvWhite   = CreateClientConVar("limbo_l4d2_menu_text", "", true, false, "Override text 'r g b a' (blank = preset)")
local cvSelect  = CreateClientConVar("limbo_l4d2_menu_select", "", true, false, "Override selected highlight 'r g b a' (blank = preset)")
local cvFont    = CreateClientConVar("limbo_l4d2_menu_font", "", true, false, "Override menu font name (blank = preset)")
local cvFontSz  = CreateClientConVar("limbo_l4d2_menu_fontsize", "24", true, false, "Menu font size", 12, 48)

local function ParseColor(str, fallback)
	local r, g, b, a = string.match(str or "", "(%d+)%s+(%d+)%s+(%d+)%s*(%d*)")
	if not r then r, g, b, a = string.match(fallback, "(%d+)%s+(%d+)%s+(%d+)%s*(%d*)") end
	return tonumber(r), tonumber(g), tonumber(b), tonumber(a) or 255
end

local function SetInPlace(c, str, fallback)
	local r, g, b, a = ParseColor(str, fallback)
	c.r, c.g, c.b, c.a = r, g, b, a
end

local function Apply()
	if not hg or not istable(hg.radialColors) then return false end
	local p = presets[cvPreset:GetString()] or presets.l4d2
	local rc = hg.radialColors
	if not IsColor(rc.black) or not IsColor(rc.option) or not IsColor(rc.white) or not IsColor(rc.selected) then return false end

	SetInPlace(rc.black,    cvBlack:GetString(),  p.black)
	SetInPlace(rc.option,   cvOption:GetString(), p.option)
	SetInPlace(rc.white,    cvWhite:GetString(),  p.white)
	SetInPlace(rc.selected, cvSelect:GetString(), p.selected)

	local fontName = cvFont:GetString() ~= "" and cvFont:GetString() or p.font
	if cvEnable:GetBool() then
		if fontName == "LimboL4D2_Menu" then
			surface.CreateFont("LimboL4D2_Menu", {font = "Stubble bold", size = cvFontSz:GetInt(), weight = 800, antialias = true, outline = true})
		end
		hg.radialFont = fontName
	else
		hg.radialFont = nil
		SetInPlace(rc.black, "", "0 0 0 152")
		SetInPlace(rc.option, "", "40 0 55 152")
		SetInPlace(rc.white, "", "255 255 255 255")
		SetInPlace(rc.selected, "", "176 40 40 100")
	end
	return true
end

for _, cv in ipairs({cvEnable, cvPreset, cvBlack, cvOption, cvWhite, cvSelect, cvFont, cvFontSz}) do
	cvars.AddChangeCallback(cv:GetName(), function() Apply() end, "limbo_l4d2_menu_theme")
end

hook.Add("InitPostEntity", "limbo_l4d2_menu_theme_init", function() timer.Simple(0, Apply) end)
hook.Add("Think", "limbo_l4d2_menu_theme_wait", function()
	if Apply() then hook.Remove("Think", "limbo_l4d2_menu_theme_wait") end
end)
timer.Simple(1, Apply)

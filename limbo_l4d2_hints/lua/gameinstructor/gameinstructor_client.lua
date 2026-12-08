local HintsTable = {}
local HintSoundPlayed = {}

net.Receive("GINetwork", function() HintsTable = net.ReadTable() or {} end)

surface.CreateFont("HintFont", {
    font = "Arial", extended = true, size = 25, weight = 700,
    antialias = true, shadow = true, outline = true
})

local ArrowTexture = Material("gi_arrow/arrow_up.png")
local ICON_SIZE = 68
local LABEL_GAP = 16
local MIN_SEPARATION_Y = 74
local MAX_LABEL_SHIFT = 210

local function DisplayHints()
    local ordered = {}
    for id, hint in pairs(HintsTable) do
        if hint and isvector(hint.position) then
            ordered[#ordered + 1] = {id = id, hint = hint, screen = hint.position:ToScreen()}
        end
    end

    table.sort(ordered, function(a, b)
        return tostring(a.id) < tostring(b.id)
    end)

    local placed = {}
    for _, item in ipairs(ordered) do
        local id, hint, pos = item.id, item.hint, item.screen
        local icon = hint.icontype
        local material = GIIcons and GIIcons[icon]
        if not material then continue end

        local x, y = pos.x, pos.y
        local offscreen = not pos.visible or pos.x < 0 or pos.x > ScrW() or pos.y < 0 or pos.y > ScrH()
        local centerX, centerY = ScrW() / 2, ScrH() / 2
        if offscreen then
            local angle = math.atan2(pos.y - centerY, pos.x - centerX)
            local radius = math.min(ScrW(), ScrH()) * 0.34
            x = math.Clamp(centerX + math.cos(angle) * radius, ICON_SIZE, ScrW() - ICON_SIZE)
            y = math.Clamp(centerY + math.sin(angle) * radius, ICON_SIZE, ScrH() - ICON_SIZE)
        end

        -- Spread nearby markers vertically so their labels remain readable.
        local baseY = y
        local shift = 0
        local function overlaps(testY)
            for _, p in ipairs(placed) do
                if math.abs(x - p.x) < 260 and math.abs(testY - p.y) < MIN_SEPARATION_Y then
                    return true
                end
            end
            return false
        end
        while overlaps(y + shift) and shift < MAX_LABEL_SHIFT do
            shift = shift + MIN_SEPARATION_Y
        end
        y = math.Clamp(baseY + shift, 42, ScrH() - 42)
        placed[#placed + 1] = {x = x, y = y}

        surface.SetMaterial(material)
        surface.SetDrawColor(255, 255, 255, 255)
        surface.DrawTexturedRectRotated(x, y, ICON_SIZE, ICON_SIZE, 0)

        local label = tostring(hint.hinttext or "")
        local textX = x + ICON_SIZE * 0.62 + LABEL_GAP
        local textY = y
        draw.SimpleText(label, "HintFont", textX + 1, textY + 1, Color(0, 0, 0, 230), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText(label, "HintFont", textX, textY, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        if not HintSoundPlayed[id] and hint.hintsound and GISounds and GISounds[hint.hintsound] then
            surface.PlaySound(GISounds[hint.hintsound])
            HintSoundPlayed[id] = true
        end
    end

    for id in pairs(HintSoundPlayed) do
        if not HintsTable[id] then HintSoundPlayed[id] = nil end
    end
end

hook.Add("HUDPaint", "LimboHints_GIHUD", DisplayHints)
hook.Add("InitPostEntity", "LimboHints_LoadClientContent", function()
    if AddGIIcons then AddGIIcons() end
    if AddGISounds then AddGISounds() end
end)

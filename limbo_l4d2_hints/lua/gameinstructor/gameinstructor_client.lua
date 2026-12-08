local HintsTable = {}
local SmoothTargetX, SmoothTargetY = {}, {}
local SmoothArrowX, SmoothArrowY = {}, {}
local HintSoundPlayed, TimeReceived = {}, {}

net.Receive("GINetwork", function() HintsTable = net.ReadTable() or {} end)

surface.CreateFont("HintFont", {
    font = "Arial", extended = false, size = 20, weight = 500,
    antialias = true, shadow = true, outline = true
})

local ArrowTexture = Material("gi_arrow/arrow_up.png")

local function DisplayHints()
    local NextY = 0
    for key in pairs(TimeReceived) do
        if not HintsTable[key] then
            TimeReceived[key], HintSoundPlayed[key] = nil, nil
            SmoothTargetX[key], SmoothTargetY[key] = nil, nil
            SmoothArrowX[key], SmoothArrowY[key] = nil, nil
        end
    end

    for index, hint in pairs(HintsTable) do
        if not hint or not isvector(hint.position) then continue end
        local pos = hint.position:ToScreen()
        local icon, label, sound = hint.icontype, hint.hinttext, hint.hintsound
        if not GIIcons or not GIIcons[icon] then continue end
        if not TimeReceived[index] then TimeReceived[index] = CurTime() end

        local cx, cy = ScrW() / 2, ScrH() / 2
        local angle = math.atan2(pos.y - cy, pos.x - cx)
        local rotation = math.NormalizeAngle(-math.deg(angle)) - 90
        local targetX = cx + math.cos(angle) * ScrH() * 0.25
        local targetY = cy + math.sin(angle) * ScrH() * 0.25
        local arrowX = cx + math.cos(angle) * ScrH() * 0.3
        local arrowY = cy + math.sin(angle) * ScrH() * 0.3

        if CurTime() < TimeReceived[index] + 2 then
            SmoothTargetX[index], SmoothTargetY[index] = cx - 50, cy + 250 + NextY
            SmoothArrowX[index], SmoothArrowY[index] = SmoothTargetX[index], SmoothTargetY[index]
            surface.SetMaterial(GIIcons[icon])
            surface.SetDrawColor(255, 255, 255, 255)
            surface.DrawTexturedRectRotated(SmoothTargetX[index], SmoothTargetY[index], 50, 50, 0)
            draw.SimpleText(label or "", "HintFont", SmoothTargetX[index] + 30, SmoothTargetY[index], color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            NextY = NextY + 65
        elseif pos.x < 0 or pos.x > ScrW() or pos.y < 0 or pos.y > ScrH() then
            SmoothTargetX[index] = Lerp(FrameTime() / 0.1, SmoothTargetX[index] or cx, targetX)
            SmoothTargetY[index] = Lerp(FrameTime() / 0.1, SmoothTargetY[index] or cy, targetY)
            SmoothArrowX[index] = Lerp(FrameTime() / 0.1, SmoothArrowX[index] or cx, arrowX)
            SmoothArrowY[index] = Lerp(FrameTime() / 0.1, SmoothArrowY[index] or cy, arrowY)
            surface.SetMaterial(GIIcons[icon])
            surface.SetDrawColor(255, 255, 255, 255)
            surface.DrawTexturedRectRotated(SmoothTargetX[index], SmoothTargetY[index], 50, 50, 0)
            surface.SetMaterial(ArrowTexture)
            surface.DrawTexturedRectRotated(SmoothArrowX[index], SmoothArrowY[index], 50, 50, rotation)
        else
            SmoothTargetX[index] = Lerp(FrameTime() / 0.1, SmoothTargetX[index] or cx, pos.x)
            SmoothTargetY[index] = Lerp(FrameTime() / 0.1, SmoothTargetY[index] or cy, pos.y)
            surface.SetMaterial(GIIcons[icon])
            surface.SetDrawColor(255, 255, 255, 255)
            surface.DrawTexturedRectRotated(SmoothTargetX[index], SmoothTargetY[index], 50, 50, 0)
            draw.SimpleText(label or "", "HintFont", SmoothTargetX[index] + 30, SmoothTargetY[index], color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end

        if not HintSoundPlayed[index] and sound and GISounds and GISounds[sound] then
            surface.PlaySound(GISounds[sound])
            HintSoundPlayed[index] = true
        end
    end
end

hook.Add("HUDPaint", "LimboHints_GIHUD", DisplayHints)
hook.Add("InitPostEntity", "LimboHints_LoadClientContent", function()
    if AddGIIcons then AddGIIcons() end
    if AddGISounds then AddGISounds() end
end)

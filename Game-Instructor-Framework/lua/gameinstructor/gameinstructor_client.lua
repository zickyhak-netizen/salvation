print("[Game Instructor [CLIENT]] Loaded.")

local HintsTable = {}
local SmoothTargetX, SmoothTargetY = {}, {}
local SmoothArrowX, SmoothArrowY = {}, {}
local HintSoundPlayed, TimeReceived = {}, {}

net.Receive("GINetwork", function()
    HintsTable = net.ReadTable() or {}
end)

surface.CreateFont("HintFont", {
    font = "Arial",
    extended = false,
    size = 20,
    weight = 500,
    antialias = true,
    shadow = true,
    outline = true
})

local function DisplayHints()
    local HintX, HintY, ArrowHintX, ArrowHintY = {}, {}, {}, {}
    local ArrowTexture = Material("gi_arrow/arrow_up.png")
    local NextY = 0

    for key in pairs(TimeReceived) do
        if not HintsTable[key] then
            TimeReceived[key] = nil
            HintSoundPlayed[key] = nil
            SmoothTargetX[key], SmoothTargetY[key] = nil, nil
            SmoothArrowX[key], SmoothArrowY[key] = nil, nil
        end
    end

    for index, hint in pairs(HintsTable) do
        if not hint or not isvector(hint.position) then continue end
        local HintPosition = hint.position
        local IconType, HintText, HintSnd = hint.icontype, hint.hinttext, hint.hintsound
        if not GIIcons or not GIIcons[IconType] then continue end

        if not TimeReceived[index] then TimeReceived[index] = CurTime() end

        local HintOnScreen = HintPosition:ToScreen()
        local HalfScreenX, HalfScreenY = ScrW() / 2, ScrH() / 2
        local Radius, ArrowRadius = ScrH() * 0.25, ScrH() * 0.3
        local angle = math.atan2(HintOnScreen.y - HalfScreenY, HintOnScreen.x - HalfScreenX)
        local rotation = math.NormalizeAngle(-math.deg(angle)) - 90

        HintX[index] = HalfScreenX + math.cos(angle) * Radius
        HintY[index] = HalfScreenY + math.sin(angle) * Radius
        ArrowHintX[index] = HalfScreenX + math.cos(angle) * ArrowRadius
        ArrowHintY[index] = HalfScreenY + math.sin(angle) * ArrowRadius

        if CurTime() < TimeReceived[index] + 2 then
            SmoothTargetX[index] = HalfScreenX - 50
            SmoothTargetY[index] = HalfScreenY + 250 + NextY
            SmoothArrowX[index], SmoothArrowY[index] = SmoothTargetX[index], SmoothTargetY[index]
            surface.SetMaterial(GIIcons[IconType])
            surface.SetDrawColor(255, 255, 255, 255)
            surface.DrawTexturedRectRotated(SmoothTargetX[index], SmoothTargetY[index], 50, 50, 0)
            draw.SimpleText(HintText or "", "HintFont", SmoothTargetX[index] + 30, SmoothTargetY[index], color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            NextY = NextY + 65
        elseif HintOnScreen.x < 0 or HintOnScreen.x > ScrW() or HintOnScreen.y < 0 or HintOnScreen.y > ScrH() then
            SmoothTargetX[index] = Lerp(FrameTime() / 0.1, SmoothTargetX[index] or HalfScreenX, HintX[index])
            SmoothTargetY[index] = Lerp(FrameTime() / 0.1, SmoothTargetY[index] or HalfScreenY, HintY[index])
            SmoothArrowX[index] = Lerp(FrameTime() / 0.1, SmoothArrowX[index] or HalfScreenX, ArrowHintX[index])
            SmoothArrowY[index] = Lerp(FrameTime() / 0.1, SmoothArrowY[index] or HalfScreenY, ArrowHintY[index])
            surface.SetMaterial(GIIcons[IconType])
            surface.SetDrawColor(255, 255, 255, 255)
            surface.DrawTexturedRectRotated(SmoothTargetX[index], SmoothTargetY[index], 50, 50, 0)
            surface.SetMaterial(ArrowTexture)
            surface.DrawTexturedRectRotated(SmoothArrowX[index], SmoothArrowY[index], 50, 50, rotation)
        else
            SmoothTargetX[index] = Lerp(FrameTime() / 0.1, SmoothTargetX[index] or HalfScreenX, HintOnScreen.x)
            SmoothTargetY[index] = Lerp(FrameTime() / 0.1, SmoothTargetY[index] or HalfScreenY, HintOnScreen.y)
            surface.SetMaterial(GIIcons[IconType])
            surface.SetDrawColor(255, 255, 255, 255)
            surface.DrawTexturedRectRotated(SmoothTargetX[index], SmoothTargetY[index], 50, 50, 0)
            draw.SimpleText(HintText or "", "HintFont", SmoothTargetX[index] + 30, SmoothTargetY[index], color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end

        if not HintSoundPlayed[index] and HintSnd and GISounds and GISounds[HintSnd] then
            surface.PlaySound(GISounds[HintSnd])
            HintSoundPlayed[index] = true
        end
    end
end

hook.Add("HUDPaint", "GIHUDManager", DisplayHints)

hook.Add("InitPostEntity", "LoadGIContentClient", function()
    if AddGIIcons then AddGIIcons() end
    if AddGISounds then AddGISounds() end
end)

concommand.Add("GIF_reload_client_content", function()
    if AddGIIcons then AddGIIcons() end
    if AddGISounds then AddGISounds() end
end)

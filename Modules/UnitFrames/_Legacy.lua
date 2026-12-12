--[[
    UnitFrames.Legacy - the SUI look for the classic-style Blizzard unit frames of Classic Era and the other classic clients.

    The retail UnitFrames.* modules (Player, Target, Boss, Colors, Core, Hide, Text, Classic) work on retail's frame structure
    (PlayerFrame.PlayerFrameContent, TargetFrame.TargetFrameContent, aura containers, ...), which the classic clients do not have.
    Core/Compat.lua switches them off there and this module applies the same options to the classic frames instead:
    bar texture, class/reaction colours, dark frame borders, PvP badge, hit indicator and the resting glow.
]]

local Module = SUI:NewModule("UnitFrames.Legacy")

local FRAME_NAMES = {
    "PlayerFrame", "PetFrame", "TargetFrame", "TargetFrameToT", "FocusFrame", "FocusFrameToT",
    "Boss1TargetFrame", "Boss2TargetFrame", "Boss3TargetFrame", "Boss4TargetFrame", "Boss5TargetFrame",
}

local healthBars, manaBars = {}, {}

local function eachFrame(callback)
    for _, name in ipairs(FRAME_NAMES) do
        local frame = _G[name]
        if frame then
            callback(frame)
        end
    end

    -- party member frames come from a pool owned by PartyFrame
    local party = _G.PartyFrame
    for i = 1, 4 do
        local member = party and party["MemberFrame" .. i]
        if member then
            callback(member)
            if member.PetFrame then
                callback(member.PetFrame)
            end
        end
    end
end

local function barOf(frame, field, key, suffix)
    local name = frame.GetName and frame:GetName()
    return frame[field] or frame[key] or (name and _G[name .. suffix])
end

local function healthBarOf(frame)
    return barOf(frame, "healthbar", "HealthBar", "HealthBar")
end

local function manaBarOf(frame)
    return barOf(frame, "manabar", "ManaBar", "ManaBar")
end

-- the frame art: PlayerFrameTexture / PetFrameTexture, TargetFrame.textureFrame.texture, TargetFrameToTTextureFrameTexture, party overlay
local function borderOf(frame)
    if frame.textureFrame and frame.textureFrame.texture then
        return frame.textureFrame.texture
    end

    if frame.PartyMemberOverlay then
        return frame.PartyMemberOverlay.Texture
    end

    local name = frame.GetName and frame:GetName()
    if name then
        return _G[name .. "Texture"] or _G[name .. "TextureFrameTexture"]
    end
end

local function applyTexture(bar, texture)
    if not bar or not bar.SetStatusBarTexture then
        return
    end

    local r, g, b, a = bar:GetStatusBarColor()
    bar:SetStatusBarTexture(texture)
    bar:SetStatusBarColor(r, g, b, a)

    local region = bar:GetStatusBarTexture()
    if region then
        region:SetDrawLayer("BORDER")
    end
end

local function customTexture()
    local texture = SUI.db.profile.general.texture
    if texture ~= [[Interface\Default]] then
        return texture
    end
end

local function colorHealthBar(bar)
    local unit = bar.unit
    if not unit then
        return
    end

    local db = SUI.db.profile.unitframes
    if db.classcolor then
        bar:SetStatusBarDesaturated(1)
        if UnitIsPlayer(unit) and UnitIsConnected(unit) and UnitClass(unit) then
            local _, class = UnitClass(unit)
            local color = SUI:GetClassColor(class)
            if color then
                bar:SetStatusBarColor(color.r, color.g, color.b)
            end
        elseif UnitIsPlayer(unit) and not UnitIsConnected(unit) then
            bar:SetStatusBarColor(0.5, 0.5, 0.5)
        elseif UnitExists(unit) then
            if UnitIsTapDenied and UnitIsTapDenied(unit) and not UnitPlayerControlled(unit) then
                bar:SetStatusBarColor(0.5, 0.5, 0.5)
            else
                local reaction = FACTION_BAR_COLORS[UnitReaction(unit, "player")]
                if reaction then
                    bar:SetStatusBarColor(reaction.r, reaction.g, reaction.b)
                end
            end
        end
    elseif customTexture() then
        bar:SetStatusBarColor(0, 0.7, 0)
    end
end

local function setHitIndicator(indicator, enabled)
    if not indicator then
        return
    end

    if enabled then
        indicator.SetText = nil
    else
        indicator:SetText(nil)
        indicator.SetText = function() end
    end
end

function Module:RefreshColors()
    if not Module:IsEnabled() then
        return
    end

    local classcolor = SUI.db.profile.unitframes.classcolor
    for bar in pairs(healthBars) do
        colorHealthBar(bar)
    end

    -- the reputation strip behind the name; the class/reaction coloured health bar says the same
    eachFrame(function(frame)
        if frame.nameBackground then
            frame.nameBackground:SetAlpha(classcolor and 0 or 1)
        end
    end)
end

function Module:RefreshTextures()
    if not Module:IsEnabled() then
        return
    end

    local texture = customTexture()
    if texture then
        for bar in pairs(healthBars) do
            applyTexture(bar, texture)
        end
        for bar in pairs(manaBars) do
            applyTexture(bar, texture)
        end
    end

    Module:RefreshColors()
end

function Module:RefreshVisibility()
    if not Module:IsEnabled() then
        return
    end

    local db = SUI.db.profile.unitframes
    for _, name in ipairs({ "PlayerPVPIcon", "TargetFramePVPIcon", "FocusFramePVPIcon" }) do
        local icon = _G[name]
        if icon then
            icon:SetAlpha(db.pvpbadge and 1 or 0)
        end
    end

    setHitIndicator(_G.PlayerHitIndicator, db.hitindicator)
    setHitIndicator(_G.PetHitIndicator, db.hitindicator)
end

local function darkenBorder(frame)
    local border = borderOf(frame)
    if border and SUI:Color() then
        border:SetDesaturated(true)
        border:SetVertexColor(unpack(SUI:Color(0.15)))
    end
end

local hookedFrames = {}

-- collects the bars of every frame that exists now and darkens the frame art; party frames are created later, so this runs again then
function Module:ApplyFrames()
    eachFrame(function(frame)
        local health, mana = healthBarOf(frame), manaBarOf(frame)
        if health then
            healthBars[health] = true
        end
        if mana then
            manaBars[mana] = true
        end

        darkenBorder(frame)

        -- target-style frames swap the art for elite/rare/boss targets
        if frame.CheckClassification and not hookedFrames[frame] then
            hookedFrames[frame] = true
            hooksecurefunc(frame, "CheckClassification", darkenBorder)
        end
    end)

    Module:RefreshTextures()
end

function Module:OnEnable()
    -- Blizzard recolours the health bar green on every value change and resets the mana bar texture on every update
    hooksecurefunc("UnitFrameHealthBar_Update", function(bar)
        if healthBars[bar] then
            colorHealthBar(bar)
        end
    end)
    hooksecurefunc("HealthBar_OnValueChanged", function(bar)
        if healthBars[bar] then
            colorHealthBar(bar)
        end
    end)
    hooksecurefunc("UnitFrameManaBar_UpdateType", function(bar)
        local texture = customTexture()
        if texture and manaBars[bar] then
            applyTexture(bar, texture)
        end
    end)

    if _G.PlayerFrame_UpdateStatus and _G.PlayerStatusTexture then
        hooksecurefunc("PlayerFrame_UpdateStatus", function()
            if IsResting() then
                PlayerStatusTexture:Hide()
            end
        end)
    end

    if _G.PartyFrame and _G.PartyFrame.UpdateMemberFrames then
        hooksecurefunc(PartyFrame, "UpdateMemberFrames", function()
            Module:ApplyFrames()
        end)
    end

    Module:ApplyFrames()
    Module:RefreshVisibility()
end

-- 12.0 secret values; keep this callable on builds that do not expose it
local canaccessvalue = canaccessvalue or function() return true end

local SUIAddon = SUI
local Style = SUIAddon:GetModule("Chat.Modern")

local _G = getfenv(0)
local hooksecurefunc = _G.hooksecurefunc
local next = _G.next
local type = _G.type

local _, class = UnitClass("player")
local color = SUIAddon:GetClassColor(class) or { r = 1, g = 1, b = 1 }

local function chatTab_SetPoint(self, _, anchor, _, _, _, shouldIgnore)
    if anchor == GeneralDockManager.scrollFrame.child and not shouldIgnore then
        self:ClearAllPoints()
        self:SetPoint("BOTTOMLEFT", anchor, "BOTTOMLEFT", 0, 0, true)
    end
end

local function chatTab_OnDragStart(self)
    local frame = _G["ChatFrame" .. self:GetID()]
    if frame then
        frame.isDragging = true
    end
end

local function chatTabText_SetPoint(self, p, anchor, rP, x, y, shouldIgnore)
    if not shouldIgnore then
        self:SetPoint(p, anchor, rP, p == "LEFT" and 8 or x, p == "CENTER" and 0 or y, true)
    end
end

local function chatTabText_SetTextColor(self, r, g, b)
    if r == NORMAL_FONT_COLOR.r and g == NORMAL_FONT_COLOR.g and b == NORMAL_FONT_COLOR.b then
        self:SetTextColor(color.r, color.g, color.b)
    end
end

local handledTabs = {}
local TAB_TEXTURES = {"Left", "Middle", "Right"}

-- Classic Era names the tab art parts differently (ChatTabArtTemplate in Classic/FloatingChatFrame.xml)
local ERA_TAB_PARTS = {
    Left = "leftTexture",
    Middle = "middleTexture",
    Right = "rightTexture",
    ActiveLeft = "leftSelectedTexture",
    ActiveMiddle = "middleSelectedTexture",
    ActiveRight = "rightSelectedTexture",
    HighlightLeft = "leftHighlightTexture",
    HighlightMiddle = "middleHighlightTexture",
    HighlightRight = "rightHighlightTexture"
}

local function tabPart(frame, key)
    return frame[key] or frame[ERA_TAB_PARTS[key]]
end

local function clearTabTextures(frame, textureList)
    for _, texture in next, textureList do
        tabPart(frame, texture):SetTexture(0)
    end
end

local function applyGlowAnchor(glow, rightOffset)
    glow:ClearAllPoints()
    glow:SetPoint("BOTTOMLEFT", 8, 2)
    glow:SetPoint("BOTTOMRIGHT", rightOffset, 2)
end

local function isAccessibleString(value)
    return type(value) == "string" and (not canaccessvalue or canaccessvalue(value))
end

local function restorePoint(target, point, relativeTo, relativePoint, offsetX, offsetY)
    if not isAccessibleString(point) then
        if isAccessibleString(relativePoint) then
            point = relativePoint
        else
            return
        end
    end

    if point == "" then
        return
    end

    local relativeType = type(relativeTo)
    if relativeType == "table" or relativeType == "userdata" then
        local resolvedRelativePoint = isAccessibleString(relativePoint) and relativePoint or point
        target:SetPoint(point, relativeTo, resolvedRelativePoint, offsetX or 0, offsetY or 0)
        return
    end

    target:SetPoint(point, offsetX or 0, offsetY or 0)
end

local function restoreTabAnchor(frame)
    local point, relativeTo, relativePoint, offsetX, offsetY = frame:GetPoint()
    restorePoint(frame, point, relativeTo, relativePoint, offsetX, offsetY)
end

local function restoreTextAnchor(text)
    local point, relativeTo, relativePoint, offsetX, offsetY = text:GetPoint()
    restorePoint(text, point, relativeTo, relativePoint, offsetX, offsetY)
end

function Style:HandleChatTab(frame)
    if not handledTabs[frame] then
        frame.Backdrop = Style:CreateBackdrop(frame, Style.db.dock.alpha)

        Style:SecureHook(frame, "SetPoint", chatTab_SetPoint)
        Style:SecureHookScript(frame, "OnDragStart", chatTab_OnDragStart)
        Style:SecureHook(frame.Text, "SetPoint", chatTabText_SetPoint)
        Style:SecureHook(frame.Text, "SetTextColor", chatTabText_SetTextColor)

        Style:SecureHookScript(frame, "OnClick", function(self)
            C_Timer.After(0, function()
                Style:UpdateMessageFonts()
            end)
        end)

        handledTabs[frame] = true
    end

    clearTabTextures(frame, TAB_TEXTURES)

    frame:SetHeight(20)
    applyGlowAnchor(frame.glow, -8)

    Style:ApplyBorderAccent(tabPart(frame, "ActiveLeft"), tabPart(frame, "ActiveMiddle"), tabPart(frame, "ActiveRight"), frame)
    Style:ApplyBorderAccent(tabPart(frame, "HighlightLeft"), tabPart(frame, "HighlightMiddle"), tabPart(frame, "HighlightRight"), frame)

    if frame.conversationIcon then
        frame.conversationIcon:SetPoint("RIGHT", frame.Text, "LEFT", 0, 0)
    end

    restoreTabAnchor(frame)

    if not frame.selectedColorTable then
        frame.Text:SetTextColor(NORMAL_FONT_COLOR.r, NORMAL_FONT_COLOR.g, NORMAL_FONT_COLOR.b)
    end

    restoreTextAnchor(frame.Text)
end

local handledMiniTabs = {}
local MINI_TAB_TEXTURES = {"Left", "Middle", "Right"}

function Style:HandleMinimizedTab(frame)
    if not handledMiniTabs[frame] then
        frame.Backdrop = Style:CreateBackdrop(frame, Style.db.dock.alpha)

        Style:HandleMaximizeButton(_G[frame:GetName() .. "MaximizeButton"])

        Style:SecureHook(frame.Text, "SetTextColor", chatTabText_SetTextColor)

        handledMiniTabs[frame] = true
    end

    clearTabTextures(frame, MINI_TAB_TEXTURES)

    frame:SetHeight(20)
    applyGlowAnchor(frame.glow, -24)

    Style:ApplyBorderAccent(tabPart(frame, "HighlightLeft"), tabPart(frame, "HighlightMiddle"), tabPart(frame, "HighlightRight"), frame)

    if not frame.selectedColorTable then
        frame.Text:SetTextColor(NORMAL_FONT_COLOR.r, NORMAL_FONT_COLOR.g, NORMAL_FONT_COLOR.b)
    end

    frame.conversationIcon:SetPoint("RIGHT", frame.Text, "LEFT", 0, 0)
end

function Style:UpdateTabAlpha()
    local alpha = Style.db.dock.alpha

    for tab in next, handledTabs do
        tab.Backdrop:UpdateAlpha(alpha)
    end
end

function Style:EnableDragHook()
    Style:SecureHook("FCFTab_OnDragStop", function(self)
        local frame = _G["ChatFrame" .. self:GetID()]
        if frame then
            if frame.isMouseOver then
                frame.isMouseOver = nil
            end

            frame.isDragging = nil
        end
    end)
end

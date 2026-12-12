--[[
    Skins.Legacy - dark skin for the most visible Blizzard frames of Classic Era and the other classic clients.

    The retail skins (Skins.*) target retail's frames and are switched off on the classic clients (Core/Compat.lua). This one covers the
    classic counterparts that exist there: tooltips, the action bar art with its end caps, the experience/reputation bar frame, the bag
    buttons, the minimap ring, the game menu and popups, and the panels built from ButtonFrameTemplate (friends list, character,
    spellbook, quest log, merchant, mail, ...). Names were checked against the Classic Era 1.15.9 and TBC Anniversary 2.5.6 UI source.
]]

local Module = SUI:NewModule("Skins.Legacy")

-- named art textures of Blizzard_ActionBar/Classic/MainMenuBar.xml and Blizzard_Minimap/Classic/Minimap.xml
local ART_TEXTURES = {
    "MainMenuBarTexture0", "MainMenuBarTexture1", "MainMenuBarTexture2", "MainMenuBarTexture3", "MainMenuBarTextureExtender",
    "MainMenuBarLeftEndCap", "MainMenuBarRightEndCap",
    "MainMenuMaxLevelBar0", "MainMenuMaxLevelBar1", "MainMenuMaxLevelBar2", "MainMenuMaxLevelBar3",
    "MinimapBorder",
}

-- the item buttons' border art is their normal texture; the icon is a separate texture and stays untouched
local BUTTONS = {
    "MainMenuBarBackpackButton", "CharacterBag0Slot", "CharacterBag1Slot", "CharacterBag2Slot", "CharacterBag3Slot", "KeyRingButton",
}

-- the chrome of PortraitFrameTemplate/ButtonFrameTemplate (Blizzard_SharedXML/Classic/SharedUIPanelTemplates.xml). Named one by one:
-- `portrait` is a texture on the same frame and must keep its picture.
local PANEL_PARTS = {
    "Bg", "TitleBg", "PortraitFrame", "TopLeftCorner", "TopRightCorner", "TopBorder", "TopTileStreaks",
    "BotLeftCorner", "BotRightCorner", "BottomBorder", "LeftBorder", "RightBorder",
}
local PANEL_NAMED_PARTS = { "BtnCornerLeft", "BtnCornerRight", "ButtonBottomBorder" }

local PANELS = {
    "CharacterFrame", "FriendsFrame", "SpellBookFrame", "QuestLogFrame", "QuestLogDetailFrame", "QuestFrame", "GossipFrame",
    "MerchantFrame", "MailFrame", "OpenMailFrame", "TradeFrame", "ItemTextFrame", "PetStableFrame", "PVPFrame", "TimeManagerFrame",
    "InspectFrame", "PlayerTalentFrame", "MacroFrame", "AddonList", "DressUpFrame", "ChannelFrame", "GuildRegistrarFrame",
    "PetitionFrame", "TabardFrame", "RaidParentFrame", "ItemSocketingFrame",
}

-- panels that are not ButtonFrameTemplate frames but only have the shared dialog border, plus loose tabs and insets
local DIALOGS = { "GameMenuFrame", "StaticPopup1", "StaticPopup2", "StaticPopup3", "StaticPopup4" }
local EXTRA_FRAMES = {
    "WhoFrameListInset", "FriendsTabHeaderTab1", "FriendsTabHeaderTab2", "FriendsTabHeaderTab3",
}

-- the frame art of the experience / reputation bars (Blizzard_ActionBar/Classic/StatusTrackingBar.xml)
local BAR_CONTAINERS = { "MainStatusTrackingBarContainer", "SecondaryStatusTrackingBarContainer" }
local BAR_ART = { "MainMenuBarTextures", "StandaloneTextures" }

local TOOLTIPS = {
    "GameTooltip", "ItemRefTooltip", "ShoppingTooltip1", "ShoppingTooltip2", "ItemRefShoppingTooltip1", "ItemRefShoppingTooltip2",
}

local BACKGROUND = { 0.015, 0.015, 0.015, 0.97 }
local BORDER = { 0.1, 0.1, 0.1, 0.9 }

local function darken(texture)
    if texture and texture.SetVertexColor then
        if texture.SetDesaturated then
            texture:SetDesaturated(true)
        end
        texture:SetVertexColor(unpack(SUI:Color(0.15)))
    end
end

local function skinPanel(frame)
    for _, key in ipairs(PANEL_PARTS) do
        darken(frame[key])
    end

    local name = frame.GetName and frame:GetName()
    if name then
        for _, suffix in ipairs(PANEL_NAMED_PARTS) do
            darken(_G[name .. suffix])
        end

        for i = 1, 10 do
            local tab = _G[name .. "Tab" .. i]
            if tab then
                SUI:Skin(tab, true)
            end
        end
    end

    if frame.NineSlice then
        SUI:Skin(frame.NineSlice, true)
    end

    local inset = frame.Inset
    if inset then
        darken(inset.Bg)
        if inset.NineSlice then
            SUI:Skin(inset.NineSlice, true)
        end
    end
end

local function skinFrames()
    for _, name in ipairs(PANELS) do
        local frame = _G[name]
        if frame then
            skinPanel(frame)
        end
    end

    for _, name in ipairs(DIALOGS) do
        local frame = _G[name]
        if frame then
            SUI:Skin(frame, true)
            if frame.Border then
                SUI:Skin(frame.Border, true)
            end
        end
    end

    for _, name in ipairs(EXTRA_FRAMES) do
        local frame = _G[name]
        if frame then
            SUI:Skin(frame, true)
            if frame.NineSlice then
                SUI:Skin(frame.NineSlice, true)
            end
        end
    end
end

local function styleTooltip(tooltip)
    local nineSlice = tooltip and tooltip.NineSlice
    if not nineSlice or (tooltip.IsForbidden and tooltip:IsForbidden()) then
        return
    end

    nineSlice:SetCenterColor(unpack(BACKGROUND))
    if SUI.db.profile.general.theme == "Dark" then
        nineSlice:SetBorderColor(unpack(BORDER))
    else
        nineSlice:SetBorderColor(unpack(SUI:Color(0.35, 1)))
    end
end

-- uncommon and better items tint the border in their quality colour, like the retail tooltip skin does
local function styleItemTooltip(tooltip)
    styleTooltip(tooltip)

    local _, link = tooltip:GetItem()
    local rarity = link and select(3, GetItemInfo(link))
    if rarity and rarity >= 2 and tooltip.NineSlice then
        local r, g, b = GetItemQualityColor(rarity)
        tooltip.NineSlice:SetBorderColor(r, g, b, 0.9)
    end
end

function Module:OnEnable()
    if not SUI:Color() then
        return
    end

    for _, name in ipairs(ART_TEXTURES) do
        darken(_G[name])
    end

    for _, name in ipairs(BUTTONS) do
        local button = _G[name]
        if button and button.GetNormalTexture then
            darken(button:GetNormalTexture())
        end
    end

    skinFrames()

    -- load-on-demand panels (talents, inspect, macros, ...) only exist once their Blizzard addon has loaded
    local loader = CreateFrame("Frame")
    loader:RegisterEvent("ADDON_LOADED")
    loader:SetScript("OnEvent", function(_, _, addon)
        if addon and addon:sub(1, 9) == "Blizzard_" then
            skinFrames()
        end
    end)

    for _, name in ipairs(BAR_CONTAINERS) do
        local container = _G[name]
        if container then
            for _, arrayName in ipairs(BAR_ART) do
                for _, texture in ipairs(container[arrayName] or {}) do
                    darken(texture)
                end
            end
        end
    end

    for _, name in ipairs(TOOLTIPS) do
        local tooltip = _G[name]
        if tooltip then
            styleTooltip(tooltip)
            tooltip:HookScript("OnShow", styleTooltip)
            if tooltip.HookScript and tooltip:HasScript("OnTooltipSetItem") then
                tooltip:HookScript("OnTooltipSetItem", styleItemTooltip)
            end
        end
    end

    -- Blizzard resets the backdrop whenever a tooltip is set up
    if _G.SharedTooltip_SetBackdropStyle then
        hooksecurefunc("SharedTooltip_SetBackdropStyle", styleTooltip)
    end
end

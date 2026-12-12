local Module = SUI:NewModule("Skins.MicroMenu");

-- Frames that hold the golden icon frames of the micro menu and the bag bar. Skin() only colours the textures that sit
-- directly on the frame it is given, so the buttons are coloured one by one and their icons are left alone.
local BAG_BUTTONS = {
    "MainMenuBarBackpackButton",
    "CharacterBag0Slot",
    "CharacterBag1Slot",
    "CharacterBag2Slot",
    "CharacterBag3Slot",
    "CharacterReagentBag0Slot",
    "KeyRingButton",
}

-- The dividers between the buttons are pooled NineSlice frames; their textures are regions of those frames.
local function paintDividers(bar)
    for _, poolName in ipairs({ "HorizontalDividersPool", "VerticalDividersPool" }) do
        local pool = bar[poolName]
        if pool and pool.EnumerateActive then
            for divider in pool:EnumerateActive() do
                for _, region in ipairs({ divider:GetRegions() }) do
                    if region.GetObjectType and region:GetObjectType() == "Texture" and region.SetVertexColor then
                        if region.SetDesaturated then
                            region:SetDesaturated(true)
                        end
                        region:SetVertexColor(unpack(SUI:Color(0.15)))
                    end
                end
            end
        end
    end
end

local function paint(texture)
    if not texture or not texture.SetVertexColor then
        return
    end
    if texture.SetDesaturated then
        texture:SetDesaturated(true)
    end
    texture:SetVertexColor(unpack(SUI:Color(0.15)))
end

-- The slot frame is an atlas that Blizzard sets again whenever the bag contents change (UpdateTextures).
local function paintBagButton(button)
    if button.GetNormalTexture then
        paint(button:GetNormalTexture())
    end
    if button.GetPushedTexture then
        paint(button:GetPushedTexture())
    end
end

function Module:OnEnable()
    if not SUI:Color() then
        return
    end

    -- Micro menu: bar art (BorderArt/BackgroundArt on Forever) plus the background of every button
    if MicroMenu then
        SUI:Skin(MicroMenu, true)
        for _, button in ipairs({ MicroMenu:GetChildren() }) do
            paint(button.Background)
            paint(button.PushedBackground)
        end
    end

    -- Bag bar: bar art plus the frame of every bag slot
    if BagsBar then
        SUI:Skin(BagsBar, true)
        paintDividers(BagsBar)
        if type(BagsBar.UpdateDividers) == "function" then
            hooksecurefunc(BagsBar, "UpdateDividers", paintDividers)
        end
    end

    local seen = {}
    local function skinBagButton(button)
        if not button or seen[button] or not button.GetNormalTexture then
            return
        end
        seen[button] = true
        paintBagButton(button)
        if type(button.UpdateTextures) == "function" then
            hooksecurefunc(button, "UpdateTextures", paintBagButton)
        end
    end

    for _, name in ipairs(BAG_BUTTONS) do
        skinBagButton(_G[name])
    end
    for _, parent in ipairs({ BagsBar, BagSlotCluster }) do
        if parent and parent.GetChildren then
            for _, child in ipairs({ parent:GetChildren() }) do
                skinBagButton(child)
            end
        end
    end
end

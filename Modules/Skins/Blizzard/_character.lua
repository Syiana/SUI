local Module = SUI:NewModule("Skins.Character");

local function getLastRegion(frame)
    if not frame or not frame.GetRegions or not frame.GetNumRegions then
        return nil
    end
    local count = frame:GetNumRegions()
    if count and count > 0 then
        return select(count, frame:GetRegions())
    end
    return nil
end

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(CharacterFrame, true)
        SUI:SkinPath("CharacterFrame.NineSlice", true)
        SUI:Skin(CharacterFrameInset, true)
        SUI:SkinPath("CharacterFrameInset.NineSlice", true)
        SUI:Skin(CharacterFrameInsetRight, true)
        SUI:SkinPath("CharacterFrameInsetRight.NineSlice", true)
        SUI:Skin(TokenFramePopup, true)
        SUI:SkinPath("TokenFramePopup.Border", true)
        SUI:Skin(CharacterStatsPane, true)
        SUI:SkinPath("ReputationFrame.ReputationDetailFrame", true)
        SUI:SkinPath("ReputationFrame.ReputationDetailFrame.Border", true)
        SUI:Skin(CurrencyTransferLog, true)
        SUI:SkinPath("CurrencyTransferLog.TitleContainer", true)
        SUI:SkinPath("CurrencyTransferLog.NineSlice", true)
        SUI:SkinPath("CurrencyTransferLogInset.NineSlice", true)
        SUI:Skin({
            CharacterFeetSlotFrame,
            CharacterHandsSlotFrame,
            CharacterWaistSlotFrame,
            CharacterLegsSlotFrame,
            CharacterFinger0SlotFrame,
            CharacterFinger1SlotFrame,
            CharacterTrinket0SlotFrame,
            CharacterTrinket1SlotFrame,
            CharacterWristSlotFrame,
            CharacterTabardSlotFrame,
            CharacterShirtSlotFrame,
            CharacterChestSlotFrame,
            CharacterBackSlotFrame,
            CharacterShoulderSlotFrame,
            CharacterNeckSlotFrame,
            CharacterHeadSlotFrame,
            CharacterMainHandSlotFrame,
            CharacterSecondaryHandSlotFrame,
            getLastRegion(CharacterMainHandSlot),
            getLastRegion(CharacterSecondaryHandSlot),
            PaperDollInnerBorderLeft,
            PaperDollInnerBorderRight,
            PaperDollInnerBorderTop,
            PaperDollInnerBorderTopLeft,
            PaperDollInnerBorderTopRight,
            PaperDollInnerBorderBottom,
            PaperDollInnerBorderBottomLeft,
            PaperDollInnerBorderBottomRight,
            PaperDollInnerBorderBottom2
        }, true, true)

        -- Tabs
        SUI:Skin(CharacterFrameTab1, true)
        SUI:Skin(CharacterFrameTab2, true)
        SUI:Skin(CharacterFrameTab3, true)

        local f = CreateFrame("Frame")
        f:RegisterEvent("ADDON_LOADED")
        f:SetScript("OnEvent", function(self, event, name)
            if name == "Blizzard_ItemSocketingUI" then
                SUI:Skin(ItemSocketingFrame, true)
                SUI:SkinPath("ItemSocketingFrame.NineSlice", true)
            end
        end)
    end
end

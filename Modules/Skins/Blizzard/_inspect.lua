local Module = SUI:NewModule("Skins.Inspect");

function Module:OnEnable()
    if (SUI:Color()) then
        local f = CreateFrame("Frame")
        f:RegisterEvent("ADDON_LOADED")
        f:SetScript("OnEvent", function(self, event, name)
            if name == "Blizzard_InspectUI" then
                SUI:Skin(InspectFrame, true)
                SUI:SkinPath("InspectFrame.NineSlice", true)
                SUI:Skin(InspectFrameInset, true)
                SUI:SkinPath("InspectFrameInset.NineSlice", true)
                SUI:Skin(InspectPaperDollItemsFrame, true)
                SUI:SkinPath("InspectPaperDollItemsFrame.InspectTalents", true)
                SUI:Skin(InspectPVPFrame, true)
                SUI:Skin({
                    InspectModelFrameBorderLeft,
                    InspectModelFrameBorderRight,
                    InspectModelFrameBorderTop,
                    InspectModelFrameBorderTopLeft,
                    InspectModelFrameBorderTopRight,
                    InspectModelFrameBorderBottom,
                    InspectModelFrameBorderBottomLeft,
                    InspectModelFrameBorderBottomRight,
                    InspectModelFrameBorderBottom2,
                    InspectFeetSlotFrame,
                    InspectHandsSlotFrame,
                    InspectWaistSlotFrame,
                    InspectLegsSlotFrame,
                    InspectFinger0SlotFrame,
                    InspectFinger1SlotFrame,
                    InspectTrinket0SlotFrame,
                    InspectTrinket1SlotFrame,
                    InspectWristSlotFrame,
                    InspectTabardSlotFrame,
                    InspectShirtSlotFrame,
                    InspectChestSlotFrame,
                    InspectBackSlotFrame,
                    InspectShoulderSlotFrame,
                    InspectNeckSlotFrame,
                    InspectHeadSlotFrame,
                    InspectSecondaryHandSlotFrame,
                }, true, true)

                -- Tabs
                SUI:Skin(InspectFrameTab1, true)
                SUI:Skin(InspectFrameTab2, true)
                SUI:Skin(InspectFrameTab3, true)

                -- Hide optional slot overlays when the inspect layout exposes them.
                local mainHandFrame = _G["InspectMainHandSlotFrame"]
                if mainHandFrame then
                    mainHandFrame:Hide()
                end

                local function hideLastRegion(frame)
                    if frame and frame.GetRegions and frame.GetNumRegions then
                        local count = frame:GetNumRegions()
                        local region = count and count > 0 and select(count, frame:GetRegions())
                        if region and region.Hide then
                            region:Hide()
                        end
                    end
                end

                hideLastRegion(_G["InspectMainHandSlot"])
                hideLastRegion(_G["InspectSecondaryHandSlot"])
            end

            if name == "Blizzard_Professions" then
                SUI:Skin(InspectRecipeFrame, true)
                SUI:SkinPath("InspectRecipeFrame.NineSlice", true)
            end
        end)
    end
end

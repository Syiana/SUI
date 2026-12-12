local Module = SUI:NewModule("Skins.LFG");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(PVEFrame, true)
        SUI:SkinPath("PVEFrame.shadows", true)
        SUI:SkinPath("PVEFrame.NineSlice", true)
        SUI:SkinPath("LFGListFrame.SearchPanel.ResultsInset", true)
        SUI:SkinPath("LFGListFrame.SearchPanel.ResultsInset.NineSlice", true)
        SUI:Skin(PVEFrameLeftInset, true)
        SUI:SkinPath("PVEFrameLeftInset.NineSlice", true)
        SUI:Skin(LFDParentFrameInset, true)
        SUI:SkinPath("LFDParentFrameInset.NineSlice", true)
        SUI:Skin(RaidFinderFrameRoleInset, true)
        SUI:SkinPath("RaidFinderFrameRoleInset.NineSlice", true)
        SUI:Skin(RaidFinderFrameBottomInset, true)
        SUI:SkinPath("RaidFinderFrameBottomInset.NineSlice", true)
        SUI:Skin(LFGListFrame, true)
        SUI:SkinPath("LFGListFrame.CategorySelection", true)
        SUI:SkinPath("LFGListFrame.CategorySelection.Inset", true)
        SUI:SkinPath("LFGListFrame.CategorySelection.Inset.NineSlice", true)
        -- Avoid skinning ApplicationViewer/EntryCreation internals; these frames are
        -- part of Blizzard's taint-sensitive Group Finder flow.
        SUI:Skin(LFDRoleCheckPopup, true)
        SUI:SkinPath("LFDRoleCheckPopup.Border", true)
        SUI:Skin(PVPReadyDialog, true)
        SUI:SkinPath("PVPReadyDialog.Border", true)

        local f = CreateFrame("Frame")
        f:RegisterEvent("ADDON_LOADED")
        f:SetScript("OnEvent", function(self, event, name)
            if name == "Blizzard_PVPUI" then
                SUI:SkinPath("PlunderstormFrame.Inset", true)
                SUI:SkinPath("PlunderstormFrame.Inset.NineSlice", true)
            end
        end)

        SUI:Skin({
            LFDQueueFrameBackground,
            LFDParentFrameRoleBackground,
            PVEFrameTopFiligree,
            PVEFrameBottomFiligree,
            PVEFrameBlueBg,
        }, true, true)

        -- Tabs
        SUI:Skin(PVEFrameTab1, true)
        SUI:Skin(PVEFrameTab2, true)
        SUI:Skin(PVEFrameTab3, true)
        SUI:Skin(PVEFrameTab4, true)
    end
end

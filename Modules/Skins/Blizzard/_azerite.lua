local Module = SUI:NewModule("Skins.Azerit");

function Module:OnEnable()
    if (SUI:Color()) then
        local f = CreateFrame("Frame")
        f:RegisterEvent("ADDON_LOADED")
        f:SetScript("OnEvent", function(self, event, name)
            if name == "Blizzard_AzeriteUI" then
                SUI:SkinPath("AzeriteEmpoweredItemUI.BorderFrame", true)
                SUI:SkinPath("AzeriteEmpoweredItemUI.BorderFrame.NineSlice", true)
            end

            if name == "Blizzard_AzeriteRespecUI" then
                SUI:Skin(AzeriteRespecFrame, true)
                SUI:SkinPath("AzeriteRespecFrame.NineSlice", true)
            end

            if name == "Blizzard_AzeriteEssenceUI" then
                SUI:Skin(AzeriteEssenceUI, true)
                SUI:SkinPath("AzeriteEssenceUI.NineSlice", true)
                SUI:SkinPath("AzeriteEssenceUI.LeftInset.NineSlice", true)
                SUI:SkinPath("AzeriteEssenceUI.RightInset.NineSlice", true)
                SUI:SkinPath("AzeriteEssenceUI.EssenceList.ScrollBar", true)
            end
        end)
    end
end

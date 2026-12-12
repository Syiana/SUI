local Module = SUI:NewModule("Skins.PvPUI");

function Module:OnEnable()
    if (SUI:Color()) then
        local f = CreateFrame("Frame")
        f:RegisterEvent("ADDON_LOADED")
        f:SetScript("OnEvent", function(self, event, name)
            if name == "Blizzard_PVPUI" then
                SUI:Skin(HonorFrame, true)
                SUI:SkinPath("HonorFrame.ConquestFrame", true)
                SUI:SkinPath("HonorFrame.Inset", true)
                SUI:SkinPath("HonorFrame.Inset.NineSlice", true)
                SUI:SkinPath("HonorFrame.BonusFrame", true)
                SUI:Skin(ConquestFrame, true)
                SUI:SkinPath("ConquestFrame.ConquestBar", true)
                SUI:SkinPath("ConquestFrame.Inset", true)
                SUI:SkinPath("ConquestFrame.Inset.NineSlice", true)
                SUI:Skin(PVPQueueFrame, true)
                SUI:SkinPath("PVPQueueFrame.HonorInset", true)
                SUI:SkinPath("PVPQueueFrame.HonorInset.NineSlice", true)
                PVPQueueFrame.HonorInset:Hide();
            end
        end)
    end
end

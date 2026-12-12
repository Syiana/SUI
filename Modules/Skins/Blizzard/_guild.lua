local Module = SUI:NewModule("Skins.Guild");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(GuildRegistrarFrame, true)
        SUI:SkinPath("GuildRegistrarFrame.NineSlice", true)
        SUI:Skin(TabardFrame, true)
        SUI:SkinPath("TabardFrame.NineSlice", true)

        local f = CreateFrame("Frame")
        f:RegisterEvent("ADDON_LOADED")
        f:SetScript("OnEvent", function(self, event, name)
            if name == "Blizzard_GuildBankUI" then
                SUI:Skin(GuildBankFrameTab1, true)
                SUI:Skin(GuildBankFrameTab2, true)
                SUI:Skin(GuildBankFrameTab3, true)
                SUI:Skin(GuildBankFrameTab4, true)
                SUI:Skin(GuildBankFrame, true)
                SUI:Skin({
                    GuildBankFrameLeft,
                    GuildBankFrameMiddle,
                    GuildBankFrameRight
                }, true, true)
                SUI:SkinPath("GuildBankFrame.MoneyFrameBG", true)
                SUI:SkinPath("GuildBankFrame.Column1", true)
                SUI:SkinPath("GuildBankFrame.Column2", true)
                SUI:SkinPath("GuildBankFrame.Column3", true)
                SUI:SkinPath("GuildBankFrame.Column4", true)
                SUI:SkinPath("GuildBankFrame.Column5", true)
                SUI:SkinPath("GuildBankFrame.Column6", true)
                SUI:SkinPath("GuildBankFrame.Column7", true)
            end
        end)
    end
end

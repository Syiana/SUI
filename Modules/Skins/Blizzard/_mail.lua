local Module = SUI:NewModule("Skins.Mail");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(MailFrame, true)
        SUI:SkinPath("MailFrame.NineSlice", true)
        SUI:Skin(OpenMailFrame, true)
        SUI:SkinPath("OpenMailFrame.NineSlice", true)
        SUI:Skin(MailFrameInset, true)
        SUI:SkinPath("MailFrameInset.NineSlice", true)
        SUI:Skin(OpenMailFrameInset, true)
        SUI:SkinPath("OpenMailFrameInset.NineSlice", true)
        SUI:Skin(SendMailMoneyInset, true)
        SUI:SkinPath("SendMailMoneyInset.NineSlice", true)
        SUI:Skin(SendMailMoneyBg, true)
        SUI:Skin(SendMailFrame, true)

        -- Tabs
        SUI:Skin(MailFrameTab1, true)
        SUI:Skin(MailFrameTab2, true)
    end
end

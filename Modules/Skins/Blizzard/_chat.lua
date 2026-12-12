local Module = SUI:NewModule("Skins.Chat");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(ChatFrame1EditBox, true)
        SUI:Skin(ChatFrame2EditBox, true)
        SUI:Skin(ChatFrame3EditBox, true)
        SUI:Skin(ChatFrame4EditBox, true)
        SUI:Skin(ChatFrame5EditBox, true)
        SUI:Skin(ChatFrame6EditBox, true)
        SUI:Skin(ChatFrame7EditBox, true)
        SUI:Skin(ChannelFrame, true)
        SUI:SkinPath("ChannelFrame.NineSlice", true)
        SUI:SkinPath("ChannelFrame.LeftInset.NineSlice", true)
        SUI:SkinPath("ChannelFrame.RightInset.NineSlice", true)
        SUI:SkinPath("ChannelFrameInset.NineSlice", true)
        SUI:Skin(ChatConfigFrame, true)
        SUI:SkinPath("ChatConfigFrame.Header", true)
        SUI:SkinPath("ChatConfigFrame.Border", true)
        SUI:Skin(ChatConfigBackgroundFrame, true)
        SUI:SkinPath("ChatConfigBackgroundFrame.NineSlice", true)
        SUI:Skin(ChatConfigCategoryFrame, true)
        SUI:SkinPath("ChatConfigCategoryFrame.NineSlice", true)
    end
end

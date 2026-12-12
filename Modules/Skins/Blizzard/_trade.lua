local Module = SUI:NewModule("Skins.Trade");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(TradeFrame, true)
        SUI:SkinPath("TradeFrame.NineSlice", true)
        SUI:SkinPath("TradeFrame.RecipientOverlay", true)
        SUI:SkinPath("TradeFrameInset.NineSlice", true)
        SUI:Skin(TradePlayerEnchantInset, true)
        SUI:SkinPath("TradePlayerEnchantInset.NineSlice", true)
        SUI:SkinPath("TradePlayerItemsInset.NineSlice", true)
        SUI:SkinPath("TradeRecipientItemsInset.NineSlice", true)
        SUI:Skin(TradeRecipientMoneyBg, true)
        SUI:SkinPath("TradeRecipientMoneyInset.NineSlice", true)
        SUI:Skin(TradeRecipientEnchantInset, true)
        SUI:SkinPath("TradeRecipientEnchantInset.NineSlice", true)
    end
end

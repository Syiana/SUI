local Module = SUI:NewModule("Skins.Item");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(ItemTextFrame, true)
        SUI:SkinPath("ItemTextFrame.NineSlice", true)
    end
end

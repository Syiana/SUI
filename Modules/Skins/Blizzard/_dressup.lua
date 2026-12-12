local Module = SUI:NewModule("Skins.Dressup")

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(DressUpFrame, true)
        SUI:SkinPath("DressUpFrame.NineSlice", true)
        SUI:SkinPath("DressUpFrame.OutfitDetailsPanel", true)
        SUI:Skin(DressUpFrameInset, true)
        SUI:SkinPath("DressUpFrameInset.NineSlice", true)
    end
end

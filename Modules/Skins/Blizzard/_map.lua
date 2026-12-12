local Module = SUI:NewModule("Skins.Map");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(WorldMapFrame, true)
        SUI:SkinPath("WorldMapFrame.BorderFrame", true)
        SUI:SkinPath("WorldMapFrame.BorderFrame.NineSlice", true)
        SUI:SkinPath("WorldMapFrame.NavBar", true)
        SUI:SkinPath("WorldMapFrame.NavBar.overlay", true)
    end
end

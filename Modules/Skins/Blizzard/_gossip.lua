local Module = SUI:NewModule("Skins.Gossip");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(GossipFrame, true)
        SUI:SkinPath("GossipFrame.NineSlice", true)
        SUI:Skin(GossipFrameInset, true)
        SUI:SkinPath("GossipFrameInset.NineSlice", true)
    end
end

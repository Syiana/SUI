local Module = SUI:NewModule("Skins.Wardrobe");

function Module:OnEnable()
    if (SUI:Color()) then
        local f = CreateFrame("Frame")
        f:RegisterEvent("ADDON_LOADED")
        f:SetScript("OnEvent", function(self, event, name)
            if name == "Blizzard_Collections" or name == "Blizzard_Wardrobe" then
                SUI:Skin(WardrobeCollectionFrame, true)
                SUI:SkinPath("WardrobeCollectionFrame.ItemsCollectionFrame", true)
                SUI:SkinPath("WardrobeCollectionFrame.ItemsCollectionFrame.NineSlice", true)
                SUI:SkinPath("WardrobeCollectionFrame.SetsCollectionFrame", true)
                SUI:SkinPath("WardrobeCollectionFrame.SetsCollectionFrame.LeftInset", true)
                SUI:SkinPath("WardrobeCollectionFrame.SetsCollectionFrame.LeftInset.NineSlice", true)
                SUI:SkinPath("WardrobeCollectionFrame.SetsCollectionFrame.RightInset", true)
                SUI:SkinPath("WardrobeCollectionFrame.SetsCollectionFrame.RightInset.NineSlice", true)
                SUI:Skin({
                    WardrobeCollectionFrameScrollFrameScrollBarBottom,
                    WardrobeCollectionFrameScrollFrameScrollBarMiddle,
                    WardrobeCollectionFrameScrollFrameScrollBarTop,
                    WardrobeCollectionFrameScrollFrameScrollBarThumbTexture
                }, true, true)
            end
        end)
    end
end

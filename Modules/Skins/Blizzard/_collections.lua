local Module = SUI:NewModule("Skins.Collections");

function Module:OnEnable()
    if (SUI:Color()) then
        local f = CreateFrame("Frame")
        f:RegisterEvent("ADDON_LOADED")
        f:SetScript("OnEvent", function(self, event, name)
            if name == "Blizzard_Collections" then
                -- Collections Frame
                SUI:Skin(CollectionsJournal, true)
                SUI:SkinPath("CollectionsJournal.NineSlice", true)

                -- Mount Journal
                SUI:Skin(MountJournal, true)
                SUI:SkinPath("MountJournal.MountDisplay", true)
                SUI:SkinPath("MountJournal.LeftInset.NineSlice", true)
                SUI:SkinPath("MountJournal.BottomLeftInset", true)
                SUI:SkinPath("MountJournal.BottomLeftInset.NineSlice", true)
                SUI:SkinPath("MountJournal.RightInset.NineSlice", true)
                SUI:SkinPath("MountJournal.BottomLeftInset.SlotButton", true)
                select(2, MountJournal.BottomLeftInset.SlotButton:GetRegions()):SetVertexColor(1, 1, 1)

                -- ToyBox
                SUI:Skin(ToyBox, true)
                SUI:SkinPath("ToyBox.iconsFrame", true)
                SUI:SkinPath("ToyBox.iconsFrame.NineSlice", true)

                -- Heirlooms Journal
                SUI:Skin(HeirloomsJournal, true)
                SUI:SkinPath("HeirloomsJournal.iconsFrame", true)
                SUI:SkinPath("HeirloomsJournal.iconsFrame.NineSlice", true)

                -- Pet Journal
                SUI:Skin(PetJournalLeftInset, true)
                SUI:SkinPath("PetJournalLeftInset.NineSlice", true)
                SUI:Skin(PetJournalPetCardInset, true)
                SUI:SkinPath("PetJournalPetCardInset.NineSlice", true)
                SUI:Skin(PetJournalPetCard, true)
                SUI:Skin(PetJournalLoadoutPet1, true)
                SUI:Skin(PetJournalLoadoutPet2, true)
                SUI:Skin(PetJournalLoadoutPet3, true)
                SUI:Skin(PetJournalLoadoutBorder, true)
                SUI:SkinPath("PetJournalRightInset.NineSlice", true)

                -- Wardrobe
                SUI:SkinPath("WardrobeCollectionFrame.ItemsCollectionFrame", true)

                -- Specific Frames
                SUI:Skin({
                    CollectionsJournalBg,
                    MountJournalListScrollFrameScrollBarThumbTexture,
                    MountJournalListScrollFrameScrollBarTop,
                    MountJournalListScrollFrameScrollBarMiddle,
                    MountJournalListScrollFrameScrollBarBottom,
                    PetJournalListScrollFrameScrollBarThumbTexture,
                    PetJournalListScrollFrameScrollBarTop,
                    PetJournalListScrollFrameScrollBarMiddle,
                    PetJournalListScrollFrameScrollBarBottom
                }, true, true)

                -- Tabs
                SUI:Skin(CollectionsJournalTab1, true)
                SUI:Skin(CollectionsJournalTab2, true)
                SUI:Skin(CollectionsJournalTab3, true)
                SUI:Skin(CollectionsJournalTab4, true)
                SUI:Skin(CollectionsJournalTab5, true)
                SUI:Skin(WardrobeCollectionFrameTab1, true)
                SUI:Skin(WardrobeCollectionFrameTab2, true)
            end
        end)
    end
end

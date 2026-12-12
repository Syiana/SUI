local Module = SUI:NewModule("Skins.SpellBook");

function Module:OnEnable()
    if (SUI:Color()) then
        local f = CreateFrame("Frame")
        f:RegisterEvent("ADDON_LOADED")
        f:SetScript("OnEvent", function(self, event, name)
            -- Professions
            if name == "Blizzard_ProfessionsBook" then
                SUI:Skin(ProfessionsBookFrame, true)
                SUI:SkinPath("ProfessionsBookFrame.NineSlice", true)
                SUI:Skin(ProfessionsBookFrameInset, true)
                SUI:SkinPath("ProfessionsBookFrameInset.NineSlice", true)
                SUI:Skin({
                    ProfessionsBookPage1,
                    ProfessionsBookPage2
                }, true, true)

                for i, v in pairs({
                    SecondaryProfession1Missing,
                    SUI:GetFramePath("SecondaryProfession1.missingText"),
                    SecondaryProfession2Missing,
                    SUI:GetFramePath("SecondaryProfession2.missingText"),
                    SecondaryProfession3Missing,
                    SUI:GetFramePath("SecondaryProfession3.missingText"),
                }) do
                    if v and v.SetVertexColor then
                        v:SetVertexColor(0.8, 0.8, 0.8)
                    end
                end
            end

            -- Spellbook
            if name == "Blizzard_PlayerSpells" then
                SUI:Skin(PlayerSpellsFrame, true)
                SUI:SkinPath("PlayerSpellsFrame.SpellBookFrame", true)
                SUI:SkinPath("PlayerSpellsFrame.NineSlice", true)

                -- Tabs
                SUI:SkinPath("PlayerSpellsFrame.SpellBookFrame.CategoryTabSystem.tabs[1]", true)
                SUI:SkinPath("PlayerSpellsFrame.SpellBookFrame.CategoryTabSystem.tabs[2]", true)
                local pageText = SUI:GetFramePath("PlayerSpellsFrame.SpellBookFrame.PagedSpellsFrame.PagingControls.PageText")
                if pageText and pageText.SetVertexColor then
                    pageText:SetVertexColor(0.8, 0.8, 0.8)
                end

                if SpellBookItemMixin and SpellBookItemMixin.UpdateVisuals then
                    hooksecurefunc(SpellBookItemMixin, "UpdateVisuals", function(item)
                        if item.Name and item.Name.SetTextColor then
                            item.Name:SetTextColor(0.8, 0.8, 0.8)
                        end
                        if item.Button and item.Button.Border and item.Button.Border.SetVertexColor then
                            item.Button.Border:SetVertexColor(0.5, 0.5, 0.5)
                        end
                    end)
                end
            end
        end)
    end
end

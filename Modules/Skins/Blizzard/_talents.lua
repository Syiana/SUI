local Module = SUI:NewModule("Skins.Talents");

function Module:OnEnable()
    if (SUI:Color()) then
        local f = CreateFrame("Frame")
        f:RegisterEvent("ADDON_LOADED")
        f:SetScript("OnEvent", function(self, event, name)
            if name == "Blizzard_PlayerSpells" then
                SUI:Skin(PlayerSpellsFrame, true)
                SUI:SkinPath("PlayerSpellsFrame.TalentsFrame", true)
                SUI:SkinPath("PlayerSpellsFrame.TalentsFrame.SearchPreviewContainer", true)
                SUI:SkinPath("PlayerSpellsFrame.TalentsFrame.SearchPreviewContainer.DefaultResultButton", true)
                SUI:SkinPath("PlayerSpellsFrame.TalentsFrame.SearchBox", true)
                SUI:SkinPath("PlayerSpellsFrame.TalentsFrame.LoadSystem", true)
                SUI:SkinPath("PlayerSpellsFrame.TalentsFrame.LoadSystem.Dropdown", true)
                SUI:Skin(HeroTalentsSelectionDialog, true)
                SUI:SkinPath("HeroTalentsSelectionDialog.NineSlice", true)
                SUI:Skin({
                    ClassTalentFrameTitleBg,
                    ClassTalentFrameBg,
                    ClassTalentFrameTalentsPvpTalentFrameTalentListBg
                }, true, true)

                -- Tabs
                SUI:SkinPath("PlayerSpellsFrame.TalentsFrame.ApplyButton", true)
                SUI:SkinPath("PlayerSpellsFrame.TabSystem.tabs[1]", true)
                SUI:SkinPath("PlayerSpellsFrame.TabSystem.tabs[2]", true)
                SUI:SkinPath("PlayerSpellsFrame.TabSystem.tabs[3]", true)

                -- Reset the legacy talent panel background only when that region exists.
                local talentsFrame = SUI:GetFramePath("PlayerSpellsFrame.TalentsFrame")
                if talentsFrame and talentsFrame.GetRegions then
                    local background = select(4, talentsFrame:GetRegions())
                    if background then
                        if background.SetVertexColor then
                            background:SetVertexColor(1, 1, 1, 0.7)
                        end
                        if background.SetDesaturated then
                            background:SetDesaturated(false)
                        end
                    end
                end
            end
        end)
    end
end

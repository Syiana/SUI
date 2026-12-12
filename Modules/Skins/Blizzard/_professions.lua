local Module = SUI:NewModule("Skins.Professions");

function Module:OnEnable()
    if (SUI:Color()) then
        local f = CreateFrame("Frame")
        f:RegisterEvent("ADDON_LOADED")
        f:SetScript("OnEvent", function(self, event, name)
            if name == "Blizzard_Professions" then
                SUI:Skin(ProfessionsFrame, true)
                SUI:SkinPath("ProfessionsFrame.NineSlice", true)
                SUI:SkinPath("ProfessionsFrame.CraftingPage.RecipeList.BackgroundNineSlice", true)
                SUI:SkinPath("ProfessionsFrame.CraftingPage.SchematicForm.NineSlice", true)
                SUI:SkinPath("ProfessionsFrame.CraftingPage.SchematicForm.Details", true)
                SUI:SkinPath("ProfessionsFrame.OrdersPage.BrowseFrame.OrderList.NineSlice", true)
                SUI:SkinPath("ProfessionsFrame.OrdersPage.BrowseFrame.RecipeList.BackgroundNineSlice", true)

                -- Tabs
                SUI:SkinPath("ProfessionsFrame.TabSystem.tabs[1]", true)
                SUI:SkinPath("ProfessionsFrame.TabSystem.tabs[2]", true)
                SUI:SkinPath("ProfessionsFrame.TabSystem.tabs[3]", true)
                SUI:SkinPath("ProfessionsFrame.OrdersPage.BrowseFrame.PublicOrdersButton", true)
                SUI:SkinPath("ProfessionsFrame.OrdersPage.BrowseFrame.GuildOrdersButton", true)
                SUI:SkinPath("ProfessionsFrame.OrdersPage.BrowseFrame.NpcOrdersButton", true)
                SUI:SkinPath("ProfessionsFrame.OrdersPage.BrowseFrame.PersonalOrdersButton", true)
            end
        end)
    end
end

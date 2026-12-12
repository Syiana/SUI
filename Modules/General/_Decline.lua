local Module = SUI:NewModule("General.Decline");

function Module:OnEnable()
    local db = SUI.db.profile.general.automation.decline
    if (db) then
        local frame = CreateFrame("Frame")
        frame:RegisterEvent("DUEL_REQUESTED")
        if C_PetBattles then -- Classic Era: no pet battles, the event name is unknown there and RegisterEvent throws
            frame:RegisterEvent("PET_BATTLE_PVP_DUEL_REQUESTED")
        end
        frame:SetScript("OnEvent", function(self, event, name)
            if event == "DUEL_REQUESTED" then
                CancelDuel()
                StaticPopup_Hide("DUEL_REQUESTED")
            elseif event == "PET_BATTLE_PVP_DUEL_REQUESTED" then
                if C_PetBattles and C_PetBattles.CancelPVPDuel then
                    C_PetBattles.CancelPVPDuel()
                end
                StaticPopup_Hide("PET_BATTLE_PVP_DUEL_REQUESTED")
            end
        end)
    end
end

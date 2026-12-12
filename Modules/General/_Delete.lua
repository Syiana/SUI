local Module = SUI:NewModule("General.Delete");

function Module:OnEnable()
    local db = SUI.db.profile.general.automation.delete
    if (db) then
        hooksecurefunc(StaticPopupDialogs["DELETE_GOOD_ITEM"], "OnShow", function(s)
            -- the popup is a GameDialog (Retail and Classic Era): the edit box is s:GetEditBox(), there is no s.editBox
            local editBox = (s.GetEditBox and s:GetEditBox()) or s.editBox
            if editBox then
                editBox:SetText(DELETE_ITEM_CONFIRM_STRING)
            end
        end)
    end
end

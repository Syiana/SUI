local Module = SUI:NewModule("Misc.Dampening");

function Module:OnEnable()
    local db = SUI.db.profile.misc.dampening
    if not db then
        return
    end

    -- Classic Era: no arena, so no dampening
    if SUI.Client.classic then
        return
    end

    -- Dampening is an arena widget. Forever does not expose every arena UI API.
    if not (C_Spell and C_Spell.GetSpellInfo
        and C_UIWidgetManager and C_UIWidgetManager.GetTopCenterWidgetSetID
        and C_UIWidgetManager.GetWidgetSetInfo
        and C_Commentator and C_Commentator.GetDampeningPercent
        and UIWidgetTopCenterContainerFrame) then
        return
    end

    local frame = CreateFrame("Frame", "Dampening_Display", UIParent, "UIWidgetTemplateIconAndText")
    local spellInfo = C_Spell.GetSpellInfo(110310)
    local widgetSetID = C_UIWidgetManager.GetTopCenterWidgetSetID()
    local widgetSetInfo = widgetSetID and C_UIWidgetManager.GetWidgetSetInfo(widgetSetID)

    if not frame or not frame.Text or not spellInfo or not widgetSetInfo then
        return
    end

    local getDampeningPercent = C_Commentator.GetDampeningPercent

    frame:SetScript("OnEvent", function(self, event, ...)
        if self[event] then
            self[event](self, ...)
        end
    end)
    frame:RegisterEvent("PLAYER_ENTERING_WORLD")
    frame:SetPoint(UIWidgetTopCenterContainerFrame.verticalAnchorPoint, UIWidgetTopCenterContainerFrame,
        UIWidgetTopCenterContainerFrame.verticalRelativePoint, 0, widgetSetInfo.verticalPadding or 0)
    frame.Text:SetParent(frame)
    frame:SetWidth(200)
    frame.Text:SetAllPoints()
    frame.Text:SetJustifyH("CENTER")

    function frame:UNIT_AURA()
        local percentage = getDampeningPercent()
        if percentage and type(percentage) == "number" and percentage > 0 then
            if not self:IsShown() then
                self:Show()
            end
            if self.dampening ~= percentage then
                self.dampening = percentage
                self.Text:SetText(spellInfo.name .. ": " .. percentage .. "%")
            end
        elseif self:IsShown() then
            self:Hide()
        end
    end

    function frame:PLAYER_ENTERING_WORLD()
        local _, instanceType = IsInInstance()
        if instanceType == "arena" then
            self:RegisterUnitEvent("UNIT_AURA", "player")
        else
            self:UnregisterEvent("UNIT_AURA")
            self:Hide()
        end
    end
end

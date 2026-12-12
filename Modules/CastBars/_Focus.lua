local Module = SUI:NewModule("CastBars.Focus");

function Module:OnEnable()
    local db = SUI.db.profile.castbars

    if (db.style == 'Custom' and db.focusCastbar) then
        if (db.focusOnTop) then
            FocusFrameSpellBar:HookScript("OnUpdate", function(self)
                self:ClearAllPoints()
                self:SetPoint("TOPLEFT", FocusFrame, "TOPLEFT", 45, 0)
            end)
        end

        FocusFrameSpellBar:HookScript("OnEvent", function(self)
            if self:IsForbidden() then return end
            if InCombatLockdown() then return end

            if db.focusSize then
                self:SetScale(db.focusSize)
            end

            self.Icon:SetSize(16, 16)
            self.Icon:ClearAllPoints()
            self.Icon:SetPoint("TOPLEFT", FocusFrameSpellBar, "TOPLEFT", -20, 2)
            -- the classic clients' shield is part of the border art and the bar has no TextBorder
            if not self.classicStyleCastBar then
                self.BorderShield:ClearAllPoints()
                self.BorderShield:SetPoint("CENTER", self.Icon, "CENTER", 0, -2.5)
            end
            self:SetSize(150, 12)
            if self.TextBorder then
                self.TextBorder:ClearAllPoints()
                self.TextBorder:SetAlpha(0)
            end
            self.Text:ClearAllPoints()
            self.Text:SetPoint("TOP", self, "TOP", 0, 2.5)
            self.Text:SetFont(STANDARD_TEXT_FONT, 11, "OUTLINE")
            if SUI:Color() then
                self.Border:SetVertexColor(unpack(SUI:Color(0.15)))
                if self.Background then
                    self.Background:SetVertexColor(unpack(SUI:Color(0.15)))
                end
            end

            if not db.icon then
                self.Icon:Hide()
            end
        end)
    end
end

local Module = SUI:NewModule("Skins.Timer");

function Module:OnEnable()
    if (SUI:Color()) then
        if TimerTracker and TimerTracker.HookScript then
            TimerTracker:HookScript("OnEvent", function(self, event, timerType, timeSeconds, totalTime)
                for i = 1, #(self.timerList or {}) do
                    local border = _G['TimerTrackerTimer' .. i .. 'StatusBarBorder']
                    if border and border.SetVertexColor then
                        border:SetVertexColor(unpack(SUI:Color(0.15)))
                    end
                end
            end)
        end

        if StopwatchFrame and StopwatchFrame.GetRegions then
            for _, region in pairs({ StopwatchFrame:GetRegions() }) do
                if region and region.SetVertexColor then
                    region:SetVertexColor(unpack(SUI:Color(0.15)))
                end
            end
        end
    end
end

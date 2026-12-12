local Module = SUI:NewModule("Skins.ActionBar");

-- The dividers between the buttons are pooled NineSlice frames; their textures are regions of those frames.
local function paintDividers(bar)
    for _, poolName in ipairs({ "HorizontalDividersPool", "VerticalDividersPool" }) do
        local pool = bar[poolName]
        if pool and pool.EnumerateActive then
            for divider in pool:EnumerateActive() do
                for _, region in ipairs({ divider:GetRegions() }) do
                    if region.GetObjectType and region:GetObjectType() == "Texture" and region.SetVertexColor then
                        if region.SetDesaturated then
                            region:SetDesaturated(true)
                        end
                        region:SetVertexColor(unpack(SUI:Color(0.15)))
                    end
                end
            end
        end
    end
end

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(MainActionBar, true)
        -- Blizzard re-creates the dividers on every layout update, so repaint after each one
        if MainActionBar then
            paintDividers(MainActionBar)
            if type(MainActionBar.UpdateDividers) == "function" then
                hooksecurefunc(MainActionBar, "UpdateDividers", paintDividers)
            end
        end
        SUI:SkinPath("MainActionBar.EndCaps", true)
        -- the gryphon textures sit on the end caps' child frames, not on EndCaps itself (shown by default on Forever)
        SUI:SkinPath("MainActionBar.EndCaps.LeftEndCap", true)
        SUI:SkinPath("MainActionBar.EndCaps.RightEndCap", true)
        SUI:SkinPath("MainActionBar.ActionBarPageNumber.UpButton", true)
        SUI:SkinPath("MainActionBar.ActionBarPageNumber.DownButton", true)
        local pageNumberText = SUI:GetFramePath("MainActionBar.ActionBarPageNumber.Text")
        if pageNumberText and pageNumberText.SetVertexColor then
            pageNumberText:SetVertexColor(unpack(SUI:Color(0.15)))
        end
        SUI:Skin(StatusTrackingBarManager, true)
        SUI:SkinPath("StatusTrackingBarManager.BottomBarFrameTexture", true)
        SUI:SkinPath("StatusTrackingBarManager.MainStatusTrackingBarContainer", true)
        SUI:SkinPath("StatusTrackingBarManager.SecondaryStatusTrackingBarContainer", true)
    end
end

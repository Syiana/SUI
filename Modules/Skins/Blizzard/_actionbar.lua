local Module = SUI:NewModule("Skins.ActionBar");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(MainActionBar, true)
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

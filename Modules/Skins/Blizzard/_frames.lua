local Module = SUI:NewModule("Skins.Frames");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(GameMenuFrame, true)
        SUI:SkinPath("GameMenuFrame.Header", true)
        SUI:SkinPath("GameMenuFrame.Border", true)
        SUI:Skin(StaticPopup1, true)
        SUI:SkinPath("StaticPopup1.Border", true)
        SUI:Skin(StaticPopup2, true)
        SUI:SkinPath("StaticPopup2.Border", true)
        SUI:Skin(StaticPopup3, true)
        SUI:SkinPath("StaticPopup3.Border", true)
        SUI:Skin(EditModeManagerFrame, true)
        SUI:SkinPath("EditModeManagerFrame.Border", true)
        SUI:Skin(VehicleSeatIndicator, true)
        SUI:Skin(ReportFrame, true)
        SUI:SkinPath("ReportFrame.Border", true)
        SUI:SkinPath("ReadyStatus.Border", true)
        SUI:SkinPath("LFGDungeonReadyStatus.Border", true)
        SUI:Skin(LFGDungeonReadyDialog, true)
        SUI:SkinPath("LFGDungeonReadyDialog.Border", true)
        SUI:SkinPath("PVPMatchScoreboard.Content", true)
        SUI:Skin(QueueStatusFrame, true)
        SUI:SkinPath("QueueStatusFrame.NineSlice", true)
        SUI:Skin(LFGListInviteDialog, true)
        SUI:SkinPath("LFGListInviteDialog.Border", true)

        if PVPMatchScoreboard and PVPMatchScoreboard.HookScript then
            PVPMatchScoreboard:HookScript("OnShow", function()
                SUI:Skin(PVPMatchScoreboard, true)
            end)
        end

        -- Tabs
        SUI:Skin(PVPScoreboardTab1, true)
        SUI:Skin(PVPScoreboardTab2, true)
        SUI:Skin(PVPScoreboardTab3, true)
    end
end

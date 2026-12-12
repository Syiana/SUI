local Module = SUI:NewModule("Skins.Quest");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(QuestFrame, true)
        SUI:SkinPath("QuestFrame.NineSlice", true)
        SUI:Skin(QuestFrameInset, true)
        SUI:SkinPath("QuestFrameInset.NineSlice", true)
        SUI:Skin(QuestLogPopupDetailFrame, true)
        SUI:SkinPath("QuestLogPopupDetailFrame.NineSlice", true)
        SUI:Skin(ObjectiveTrackerFrame, true)
        SUI:SkinPath("ObjectiveTrackerFrame.Header", true)
        SUI:Skin(CampaignQuestObjectiveTracker, true)
        SUI:SkinPath("CampaignQuestObjectiveTracker.Header", true)
        SUI:Skin(QuestObjectiveTracker, true)
        SUI:SkinPath("QuestObjectiveTracker.Header", true)
        SUI:Skin(ProfessionsRecipeTracker, true)
        SUI:SkinPath("ProfessionsRecipeTracker.Header", true)
        SUI:Skin(ScenarioObjectiveTracker, true)
        SUI:SkinPath("ScenarioObjectiveTracker.Header", true)
        SUI:Skin({
            QuestNPCModelTopBorder,
            QuestNPCModelRightBorder,
            QuestNPCModelTopRightCorner,
            QuestNPCModelBottomRightCorner,
            QuestNPCModelBottomBorder,
            QuestNPCModelBottomLeftCorner,
            QuestNPCModelLeftBorder,
            QuestNPCModelTopLeftCorner,
            QuestNPCModelTextTopBorder,
            QuestNPCModelTextRightBorder,
            QuestNPCModelTextTopRightCorner,
            QuestNPCModelTextBottomRightCorner,
            QuestNPCModelTextBottomBorder,
            QuestNPCModelTextBottomLeftCorner,
            QuestNPCModelTextLeftBorder,
            QuestNPCModelTextTopLeftCorner
        }, true, true)
    end
end

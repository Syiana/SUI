local Module = SUI:NewModule("General.Talkhead");

function Module:OnEnable()
    local cosmetic = SUI.db.profile.general.cosmetic
    local db = cosmetic.talkhead
    if cosmetic.talkinghead ~= nil then
        db = cosmetic.talkinghead
    end

    -- the talking head only exists on retail
    if not db and TalkingHeadFrame then
        hooksecurefunc(TalkingHeadFrame, "PlayCurrent", function()
            TalkingHeadFrame:Hide()
        end)
    end
end

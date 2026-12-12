local Module = SUI:NewModule("Misc.Losecontrol");

function Module:OnEnable()
    local db = SUI.db.profile.misc.losecontrol
    -- Classic Era: no LossOfControlFrame (it is missing from Blizzard_FrameXML_Vanilla.toc)
    if (db and LossOfControlFrame) then
        LossOfControlFrame:ClearAllPoints()
        LossOfControlFrame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
        select(1, LossOfControlFrame:GetRegions()):SetAlpha(0)
        select(2, LossOfControlFrame:GetRegions()):SetAlpha(0)
        select(3, LossOfControlFrame:GetRegions()):SetAlpha(0)
    end
end

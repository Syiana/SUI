local Module = SUI:NewModule("Skins.Communities");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(CommunitiesFrame, true)
        SUI:SkinPath("CommunitiesFrame.GuildMemberDetailFrame", true)
        SUI:SkinPath("CommunitiesFrame.GuildMemberDetailFrame.Border", true)
        SUI:SkinPath("CommunitiesFrame.ChatEditBox", true)
        SUI:SkinPath("CommunitiesFrame.Chat.InsetFrame", true)
        SUI:SkinPath("CommunitiesFrame.Chat.InsetFrame.NineSlice", true)
        SUI:SkinPath("CommunitiesFrame.MemberList.InsetFrame", true)
        SUI:SkinPath("CommunitiesFrame.MemberList.InsetFrame.NineSlice", true)
        SUI:SkinPath("CommunitiesFrame.NineSlice", true)
        SUI:SkinPath("CommunitiesFrame.MemberList.ColumnDisplay", true)
        SUI:Skin(CommunitiesFrameInset, true)
        SUI:SkinPath("CommunitiesFrameInset.NineSlice", true)
        SUI:Skin(CommunitiesFrameCommunitiesList, true)
        SUI:SkinPath("CommunitiesFrameCommunitiesList.InsetFrame", true)
        SUI:SkinPath("CommunitiesFrameCommunitiesList.InsetFrame.NineSlice", true)
        SUI:Skin(CommunitiesFrameGuildDetailsFrame, true)
        SUI:SkinPath("CommunitiesFrame.GuildBenefitsFrame", true)
        SUI:SkinPath("ClubFinderGuildFinderFrame.InsetFrame", true)
        SUI:SkinPath("ClubFinderGuildFinderFrame.InsetFrame.NineSlice", true)
        SUI:SkinPath("ClubFinderCommunityAndGuildFinderFrame.InsetFrame", true)
        SUI:SkinPath("ClubFinderCommunityAndGuildFinderFrame.InsetFrame.NineSlice", true)
        SUI:Skin({
            CommunitiesFrameCommunitiesListListScrollFrameThumbTexture,
            CommunitiesFrameCommunitiesListListScrollFrameTop,
            CommunitiesFrameCommunitiesListListScrollFrameMiddle,
            CommunitiesFrameCommunitiesListListScrollFrameBottom
        }, true, true)
    end
end

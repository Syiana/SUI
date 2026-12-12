local Module = SUI:NewModule("Skins.Friendlist");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(AddFriendEntryFrame, true)
        SUI:SkinPath("AddFriendFrame.Border", true)
        SUI:Skin(FriendsFrame, true)
        SUI:SkinPath("FriendsFrame.NineSlice", true)
        SUI:Skin(FriendsFrameInset, true)
        SUI:SkinPath("FriendsFrameInset.NineSlice", true)
        SUI:Skin(FriendsFriendsFrame, true)
        SUI:SkinPath("FriendsFriendsFrame.Border", true)
        SUI:Skin(RecruitAFriendFrame, true)
        SUI:SkinPath("RecruitAFriendFrame.RecruitList", true)
        SUI:SkinPath("RecruitAFriendFrame.RecruitList.Header", true)
        SUI:SkinPath("RecruitAFriendFrame.RecruitList.ScrollFrameInset", true)
        SUI:SkinPath("RecruitAFriendFrame.RecruitList.ScrollFrameInset.NineSlice", true)
        SUI:SkinPath("RecruitAFriendFrame.RewardClaiming", true)
        SUI:SkinPath("RecruitAFriendFrame.RewardClaiming.Inset", true)
        SUI:SkinPath("RecruitAFriendFrame.RewardClaiming.Inset.NineSlice", true)
        SUI:Skin(RecruitAFriendRecruitmentFrame, true)
        SUI:SkinPath("RecruitAFriendRecruitmentFrame.Border", true)
        
        -- Handle Who Frame elements (may not exist in current version)
        local whoFrameListInset = _G["WhoFrameListInset"]
        if whoFrameListInset then
            SUI:Skin(whoFrameListInset, true)
            if whoFrameListInset.NineSlice then
                SUI:Skin(whoFrameListInset.NineSlice, true)
            end
        end
        
        local whoFrameEditBoxInset = _G["WhoFrameEditBoxInset"]
        if whoFrameEditBoxInset then
            SUI:Skin(whoFrameEditBoxInset, true)
            if whoFrameEditBoxInset.NineSlice then
                SUI:Skin(whoFrameEditBoxInset.NineSlice, true)
            end
        end
        
        SUI:SkinPath("FriendsFrameBattlenetFrame.BroadcastFrame", true)
        SUI:SkinPath("FriendsFrameBattlenetFrame.BroadcastFrame.Border", true)

        -- Tabs
        SUI:Skin(FriendsTabHeaderTab1, true)
        SUI:Skin(FriendsTabHeaderTab2, true)
        SUI:Skin(FriendsTabHeaderTab3, true)
        SUI:Skin(FriendsFrameTab1, true)
        SUI:Skin(FriendsFrameTab2, true)
        SUI:Skin(FriendsFrameTab3, true)
        SUI:Skin(FriendsFrameTab4, true)
    end
end

local Module = SUI:NewModule("Skins.Merchant");

function Module:OnEnable()
    if (SUI:Color()) then
        SUI:Skin(MerchantFrame, true)
        SUI:SkinPath("MerchantFrame.NineSlice", true)
        SUI:Skin(MerchantFrameInset, true)
        SUI:SkinPath("MerchantFrameInset.NineSlice", true)
        SUI:Skin(StackSplitFrame, true)
        SUI:Skin(MerchantMoneyBg, true)
        SUI:Skin(MerchantMoneyInset, true)
        SUI:SkinPath("MerchantMoneyInset.NineSlice", true)
        SUI:Skin({
            MerchantBuyBackItemSlotTexture,
        }, true, true)

        -- Merchant buttons vary by game type and available UI modules.
        local function darkenButtonRegion(button)
            if not button or not button.GetRegions then
                return
            end
            local region = select(1, button:GetRegions())
            if region and region.SetVertexColor then
                region:SetVertexColor(.15, .15, .15)
            end
        end

        darkenButtonRegion(MerchantRepairItemButton)
        darkenButtonRegion(MerchantRepairAllButton)
        darkenButtonRegion(MerchantGuildBankRepairButton)
        darkenButtonRegion(MerchantSellAllJunkButton)

        -- Tabs
        SUI:Skin(MerchantFrameTab1, true)
        SUI:Skin(MerchantFrameTab2, true)
    end
end

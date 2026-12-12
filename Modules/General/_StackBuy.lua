local Module = SUI:NewModule("General.Stackbuy");
local GetItemInfo = C_Item and C_Item.GetItemInfo or GetItemInfo

function Module:OnEnable()
    local db = SUI.db.profile.general.automation.stackbuy
    if (db) then
        local NEW_ITEM_VENDOR_STACK_BUY = ITEM_VENDOR_STACK_BUY
        if NEW_ITEM_VENDOR_STACK_BUY then -- Classic Era: global string may be missing
            ITEM_VENDOR_STACK_BUY = "|cffa9ff00" .. NEW_ITEM_VENDOR_STACK_BUY .. "|r"
        end
        local origMerchantItemButton_OnModifiedClick = _G.MerchantItemButton_OnModifiedClick
        local function MerchantItemButton_OnModifiedClickHook(self, ...)
            origMerchantItemButton_OnModifiedClick(self, ...)
            if (IsAltKeyDown()) then
                local maxStack = select(8, GetItemInfo(GetMerchantItemLink(self:GetID())))
                local _, _, _, quantity = GetMerchantItemInfo(self:GetID())

                if (maxStack and maxStack > 1) then
                    BuyMerchantItem(self:GetID(), floor(maxStack / quantity))
                end
            end
        end

        MerchantItemButton_OnModifiedClick = MerchantItemButton_OnModifiedClickHook
    end
end

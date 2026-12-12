local Module = SUI:NewModule("General.Sell");

function Module:OnEnable()
    local db = SUI.db.profile.general.automation.sell
    if (db) then
        local getNumSlots = (C_Container and C_Container.GetContainerNumSlots) or _G.GetContainerNumSlots
        local getItemLink = (C_Container and C_Container.GetContainerItemLink) or _G.GetContainerItemLink
        local useItem = (C_Container and C_Container.UseContainerItem) or _G.UseContainerItem
        local getItemInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
        if not getNumSlots or not getItemLink or not useItem or not getItemInfo then return end

        local g = CreateFrame("Frame")
        g:RegisterEvent("MERCHANT_SHOW")
        g:SetScript("OnEvent", function()
            for bag = 0, 4 do
                local numSlots = getNumSlots(bag) or 0
                for slot = 1, numSlots do
                    local link = getItemLink(bag, slot)
                    if link then
                        local _, _, quality = getItemInfo(link)
                        if quality == 0 then
                            useItem(bag, slot)
                        end
                    end
                end
            end
        end)
    end
end

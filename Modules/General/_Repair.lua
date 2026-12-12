local Module = SUI:NewModule("General.Repair");

function Module:OnEnable()
    local db = SUI.db.profile.general.automation.repair
    if (db ~= 'Default') then
        local g = CreateFrame("Frame")
        g:RegisterEvent("MERCHANT_SHOW")
        g:SetScript("OnEvent", function()
            if (CanMerchantRepair()) then
                local cost = GetRepairAllCost()
                if cost > 0 then
                    local money = GetMoney()
                    -- Classic Era: no guild bank, so no guild repairs
                    if IsInGuild() and db == 'Guild' and GetGuildBankWithdrawMoney and CanGuildBankRepair then
                        local guildMoney = GetGuildBankWithdrawMoney()
                        if guildMoney > GetGuildBankMoney() then
                            guildMoney = GetGuildBankMoney()
                        end

                        if guildMoney > cost and CanGuildBankRepair() then
                            RepairAllItems(1)
                            print(format("|cfff07100Repair cost covered by G-Bank: %.1fg|r", cost * 0.0001))
                            return
                        end
                    end
                    if money > cost then
                        RepairAllItems()
                        print(format("|cffead000Repair cost: %.1fg|r", cost * 0.0001))
                    else
                        print("Not enough gold to cover the repair cost.")
                    end
                end
            end
        end)
    end
end

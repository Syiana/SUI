-- 12.0 secret values; keep this callable on builds that do not expose it
local canaccessvalue = canaccessvalue or function() return true end

local Module = SUI:NewModule("General.AfkCam");

function Module:OnEnable()
    local db = SUI.db.profile.general.cosmetic.afkscreen
    if (db) then
        local C_PvP = C_PvP
        local CompactRaidFrameContainer = CompactRaidFrameContainer
        local CreateFrame = CreateFrame
        local InCombatLockdown = InCombatLockdown
        local LFGDungeonReadyDialog = LFGDungeonReadyDialog
        local Minimap = Minimap
        local MoveViewRightStart = MoveViewRightStart
        local MoveViewRightStop = MoveViewRightStop
        local PartyFrame = PartyFrame
        local PVPReadyDialog = PVPReadyDialog
        local UIFrameFadeOut = UIFrameFadeOut
        local UIParent = UIParent
        local UnitIsAFK = UnitIsAFK
        local UnitIsDead = UnitIsDead
        local PName = UnitName("player")
        local PLevel = UnitLevel("player")
        local PClass = select(2, UnitClass("player"))
        local PRace = select(2, UnitRace("player"))
        local PFaction = UnitFactionGroup("player")
        local color = SUI:GetClassColor(PClass) or { r = 1, g = 1, b = 1 }
        local PGuild = " "

        local font = STANDARD_TEXT_FONT
        local blank = [[Interface\AddOns\SUI\textures\blank.tga]]
        local normTex = [[Interface\AddOns\SUI\textures\normTex.tga]]

        local frame = CreateFrame("Frame")
        frame:RegisterEvent("PLAYER_GUILD_UPDATE")
        frame:RegisterEvent("PLAYER_ENTERING_WORLD")

        local function UpdateColor(t)
            if t == template then return end

            if t == "Transparent" then
                local balpha = 1
                if t == "Transparent" then balpha = 0.7 end
                local borderr, borderg, borderb = { .125, .125, .125 }
                local backdropr, backdropg, backdropb = { .05, .05, .05 }
                local backdropa = balpha
            end

            local template = t
        end

        local function SetTemplate(f, t, tex)
            if tex then
                local texture = normTex
            else
                local texture = blank
            end

            UpdateColor(t)
        end

        local function addapi(object)
            if not object then
                return
            end

            local mt = getmetatable(object)
            local index = mt and mt.__index
            if type(index) == "table" and not index.SetTemplate then
                index.SetTemplate = SetTemplate
            end
        end

        local object = CreateFrame("Frame")
        addapi(object)
        addapi(object:CreateTexture())
        addapi(object:CreateFontString())

        local AFKPanel = CreateFrame("Frame", "AFKPanel", nil)
        AFKPanel:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", -2, -2)
        AFKPanel:SetPoint("TOPRIGHT", UIParent, "BOTTOMRIGHT", 2, 150)
        AFKPanel:SetTemplate("Transparent")
        AFKPanel:Hide()

        local AFKPanelTop = CreateFrame("Frame", "AFKPanelTop", nil)
        AFKPanelTop:SetPoint("TOPLEFT", UIParent, "TOPLEFT", -2, 2)
        AFKPanelTop:SetPoint("BOTTOMRIGHT", UIParent, "TOPRIGHT", 2, -80)
        AFKPanelTop:SetTemplate("Transparent")
        AFKPanelTop:SetFrameStrata("FULLSCREEN")
        AFKPanelTop:Hide()

        AFKPanelTop.Text = AFKPanelTop:CreateFontString(nil, "OVERLAY")
        AFKPanelTop.Text:SetPoint("CENTER", AFKPanelTop, "CENTER", 0, 0)
        AFKPanelTop.Text:SetFont(font, 40, "OUTLINE")
        AFKPanelTop.Text:SetText("AFK")
        AFKPanelTop.Text:SetTextColor(color.r, color.g, color.b)

        AFKPanelTop.DateText = AFKPanelTop:CreateFontString(nil, "OVERLAY")
        AFKPanelTop.DateText:SetPoint("BOTTOMLEFT", AFKPanelTop, "BOTTOMRIGHT", -100, 44)
        AFKPanelTop.DateText:SetFont(font, 15, "OUTLINE")

        AFKPanelTop.ClockText = AFKPanelTop:CreateFontString(nil, "OVERLAY")
        AFKPanelTop.ClockText:SetPoint("BOTTOMLEFT", AFKPanelTop, "BOTTOMRIGHT", -100, 20)
        AFKPanelTop.ClockText:SetFont(font, 20, "OUTLINE")

        AFKPanelTop.PlayerNameText = AFKPanelTop:CreateFontString(nil, "OVERLAY")
        AFKPanelTop.PlayerNameText:SetPoint("LEFT", AFKPanelTop, "LEFT", 25, 19)
        AFKPanelTop.PlayerNameText:SetFont(font, 26, "OUTLINE")
        AFKPanelTop.PlayerNameText:SetText(PName)
        AFKPanelTop.PlayerNameText:SetTextColor(color.r, color.g, color.b)

        AFKPanel.Text = AFKPanelTop:CreateFontString(nil, "OVERLAY")
        AFKPanel.Text:SetPoint("CENTER", AFKPanel, "CENTER", 0, 15)
        AFKPanel.Text:SetFont(font, 110, "OUTLINE")
        AFKPanel.Text:SetText("|cffea00ffS|r|cff00a2ffUI|r")

        -- Set Up the Player Model
        AFKPanel.playerModel = CreateFrame('PlayerModel', nil, AFKPanel);
        AFKPanel.playerModel:SetSize(800, 1200)
        AFKPanel.playerModel:SetPoint("RIGHT", AFKPanel, "RIGHT", 250, 110)
        AFKPanel.playerModel:SetUnit('player');
        AFKPanel.playerModel:SetAnimation(0);
        AFKPanel.playerModel:SetRotation(math.rad(-15));
        AFKPanel.playerModel:SetCamDistanceScale(1.2);

        if IsInGuild() then
            frame:SetScript("OnEvent", function()
                if IsInGuild() then
                    local guildName = GetGuildInfo("player")

                    if guildName then
                        AFKPanelTop.GuildText = AFKPanelTop:CreateFontString(nil, "OVERLAY")
                        AFKPanelTop.GuildText:SetPoint("LEFT", AFKPanelTop, "LEFT", 25, -3)
                        AFKPanelTop.GuildText:SetFont(font, 15, "OUTLINE")
                        AFKPanelTop.GuildText:SetText("|cff0394ff" .. guildName .. "|r")
                    end
                end
            end)

            AFKPanelTop.PlayerInfoText = AFKPanelTop:CreateFontString(nil, "OVERLAY")
            AFKPanelTop.PlayerInfoText:SetPoint("LEFT", AFKPanelTop, "LEFT", 25, -20)
            AFKPanelTop.PlayerInfoText:SetFont(font, 15, "OUTLINE")
            AFKPanelTop.PlayerInfoText:SetText(LEVEL .. " " .. PLevel .. " " .. PFaction .. " " .. PClass)
        else
            AFKPanelTop.PlayerInfoText = AFKPanelTop:CreateFontString(nil, "OVERLAY")
            AFKPanelTop.PlayerInfoText:SetPoint("LEFT", AFKPanelTop, "LEFT", 25, -3)
            AFKPanelTop.PlayerInfoText:SetFont(font, 15, "OUTLINE")
            AFKPanelTop.PlayerInfoText:SetText(LEVEL .. " " .. PLevel .. " " .. PFaction .. " " .. PClass)
        end

        local interval = 0
        local isActive = false
        local queueResetPending = false

        -- Classic Era has no arenas and therefore no C_PvP.IsArena
        local function IsArena()
            return C_PvP and C_PvP.IsArena and C_PvP.IsArena()
        end

        local function ShowAFKScreen()
            if isActive then return end
            MoveViewRightStart(0.1)
            AFKPanel:Show()
            AFKPanelTop:Show()
            Minimap:Hide()
            isActive = true
        end

        local function HideAFKScreen()
            if not isActive then return end
            MoveViewRightStop()
            AFKPanel:Hide()
            AFKPanelTop:Hide()
            Minimap:Show()
            isActive = false
        end

        local function ResetAFKScreenState()
            MoveViewRightStop()
            AFKPanel:Hide()
            AFKPanelTop:Hide()
            Minimap:Show()
            isActive = false
        end

        AFKPanelTop:SetScript("OnUpdate", function(self, elapsed)
            interval = interval - elapsed
            if (interval <= 0) then
                AFKPanelTop.ClockText:SetText(format("%s", date("%H:%M:%S")))
                AFKPanelTop.DateText:SetText(format("%s", date("%a %b/%d")))
                interval = 0.5
            end
        end)

        local OnEvent = function(self, event, unit)
            if event == "PLAYER_FLAGS_CHANGED" then
                local isArena = IsArena()
                if unit == "player" then
                    local isAFK = UnitIsAFK(unit)
                    local isDead = UnitIsDead(unit)
                    if canaccessvalue(isAFK) and isAFK and not (canaccessvalue(isDead) and isDead) and not InCombatLockdown() and not isArena then
                        queueResetPending = false
                        ShowAFKScreen()
                    elseif isAFK ~= nil and canaccessvalue(isAFK) and not isAFK and not InCombatLockdown() then
                        ResetAFKScreenState()
                    end
                end
            elseif event == "PLAYER_LEAVING_WORLD" then
                MoveViewRightStop()
            elseif event == "PLAYER_DEAD" then
                local isAFK = UnitIsAFK("player")
                if canaccessvalue(isAFK) and isAFK then
                    ResetAFKScreenState()
                end
            end
        end

        AFKPanel:RegisterEvent("PLAYER_ENTERING_WORLD")
        AFKPanel:RegisterEvent("PLAYER_LEAVING_WORLD")
        AFKPanel:RegisterEvent("PLAYER_FLAGS_CHANGED")
        AFKPanel:RegisterEvent("PLAYER_DEAD")
        AFKPanel:SetScript("OnEvent", OnEvent)
        AFKPanel:SetScript("OnShow", function(self)
            UIParent:SetAlpha(0);
            -- the retail party/raid containers are missing on some classic clients
            if PartyFrame then PartyFrame:Hide() end
            if CompactRaidFrameContainer then CompactRaidFrameContainer:Hide() end
        end)

        AFKPanel:SetScript("OnHide", function(self)
            UIFrameFadeOut(UIParent, 0.5, 0, 1)
            if PartyFrame then PartyFrame:Show() end
            if CompactRaidFrameContainer then CompactRaidFrameContainer:Show() end
        end)

        local leaveAFK = CreateFrame("Frame")
        leaveAFK:RegisterEvent("PLAYER_LEAVE_COMBAT")
        leaveAFK:RegisterEvent("PLAYER_REGEN_ENABLED")
        leaveAFK:SetScript("OnEvent", function()
            local isAFK = UnitIsAFK("player")
            if isActive and isAFK ~= nil and canaccessvalue(isAFK) and not isAFK then
                ResetAFKScreenState()
            end
        end)

        local function HookQueuePopup(frame)
            if not frame or frame.SUIAFKHooked then return end
            frame:HookScript("OnShow", function()
                ResetAFKScreenState()
                queueResetPending = true
            end)
            frame:HookScript("OnHide", function()
                if queueResetPending then
                    queueResetPending = false
                    return
                end
                local isArena = IsArena()
                local isAFK = UnitIsAFK("player")
                local isDead = UnitIsDead("player")
                if canaccessvalue(isAFK) and isAFK and not (canaccessvalue(isDead) and isDead) and
                    not InCombatLockdown() and not isArena then
                    ShowAFKScreen()
                end
            end)
            frame.SUIAFKHooked = true
        end

        HookQueuePopup(PVPReadyDialog)
        HookQueuePopup(LFGDungeonReadyDialog)
    end
end

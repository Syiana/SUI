--[[
    SUI - Core/Compat.lua

    Decides which modules run on which client, in one place. No module has to know about clients.

    1. SUI.ModuleClients lists the module groups that are limited to certain clients (default: every client).
       A key is a module name or a dotted prefix ("Skins" covers "Skins.Chat"); the longest match wins.
    2. On clients SUI is not developed against (see SUI.Client.verified) every module's OnEnable is guarded: a module that
       errors is switched off, reported with a single line in the chat, and the error is stored in SUIDB so it can be
       read back from the SavedVariables file (SUIDB.global.compat.failures[client][module]).
    3. /suicompat shows the state and can force a module on or off (stored in SUIDB.global.compat.override).

    The decision is taken in SUI:OnEnable. AceAddon enables the modules only after that returns, and the database exists
    by then, which is why the overrides can be honoured.
]]

local ALL = true
local RETAIL_FAMILY = { retail = true, forever = true }
local CLASSIC_FAMILY = { era = true, tbc = true, wrath = true, cata = true, mists = true }

SUI.ModuleClients = {
    -- skins of Blizzard's retail frames (PlayerSpellsFrame, PVEFrame, ...)
    ["Skins"] = RETAIL_FAMILY,
    -- ...except the ones for third-party addons, which exist on every client
    ["Skins.DetailsSUI"] = ALL,
    ["Skins.Bartender"] = ALL,
    -- ...and the dark skin for the classic counterparts of the most visible frames
    ["Skins.Legacy"] = CLASSIC_FAMILY,
    -- QuickJoinToastButton only exists on the modern UI
    ["Chat.Quickjoin"] = RETAIL_FAMILY,
    -- arena/retail-only features: no arenas on the classic clients, and no LossOfControlFrame (Blizzard_FrameXML_Vanilla.toc)
    ["Misc.Dampening"] = RETAIL_FAMILY,
    ["Misc.Surrender"] = RETAIL_FAMILY,
    ["Misc.Losecontrol"] = RETAIL_FAMILY,
    -- the unit frame modules work on retail's frame structure (PlayerFrameContent, TargetFrameContent, aura containers, ...);
    -- the classic clients have the classic-style frames, which UnitFrames.Legacy styles instead
    ["UnitFrames.Player"] = RETAIL_FAMILY,
    ["UnitFrames.Target"] = RETAIL_FAMILY,
    ["UnitFrames.Boss"] = RETAIL_FAMILY,
    ["UnitFrames.Colors"] = RETAIL_FAMILY,
    ["UnitFrames.Core"] = RETAIL_FAMILY,
    ["UnitFrames.Hide"] = RETAIL_FAMILY,
    ["UnitFrames.Text"] = RETAIL_FAMILY,
    ["UnitFrames.Classic"] = RETAIL_FAMILY,
    ["UnitFrames.Legacy"] = CLASSIC_FAMILY,
}

local PREFIX = "|cffea00ffS|r|cff00a2ffUI|r:"

--- Value of the longest key in `tbl` that equals `name` or is a dotted prefix of it.
local function bestMatch(tbl, name)
    local best, bestLength
    for key, value in pairs(tbl) do
        if (name == key or name:sub(1, #key + 1) == key .. ".") and (not bestLength or #key > bestLength) then
            best, bestLength = value, #key
        end
    end
    return best
end

local function compatStore()
    local global = SUI.db and SUI.db.global
    if not global then
        return nil
    end
    global.compat = global.compat or {}
    global.compat.override = global.compat.override or {}
    global.compat.failures = global.compat.failures or {}
    return global.compat
end

function SUI:IsModuleSupported(name)
    local store = compatStore()
    local override = store and bestMatch(store.override, name)
    if override ~= nil then
        return override
    end

    local clients = bestMatch(self.ModuleClients, name)
    if clients == nil or clients == ALL then
        return true
    end
    return clients[self.Client.id] == true
end

local state = { skipped = {}, failed = {} }
SUI.compat = state

local function addonVersion()
    local metadata = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
    return metadata and metadata("SUI", "Version") or "?"
end

-- Runs a module's OnEnable; if it errors the module is switched off and the error recorded.
local function guard(module, name)
    local original = module.OnEnable
    if type(original) ~= "function" or module.__suiGuarded then
        return
    end
    module.__suiGuarded = true

    module.OnEnable = function(self, ...)
        local ok, err = pcall(original, self, ...)
        if ok then
            return
        end

        state.failed[#state.failed + 1] = name
        local store = compatStore()
        if store then
            local id = SUI.Client.id
            store.failures[id] = store.failures[id] or {}
            store.failures[id][name] = { error = tostring(err):sub(1, 500), version = addonVersion(), date = date("%Y-%m-%d %H:%M") }
        end
        self:Disable()
    end
end

-- only a problem is worth a chat line: modules that are not available on this client are by design (see /suicompat)
local function printSummary()
    local failed = #state.failed
    if failed > 0 then
        print(PREFIX, ("%s: %d module(s) switched off after errors. /suicompat shows details."):format(SUI.Client.name, failed))
    end
end

function SUI:OnEnable()
    wipe(state.skipped)
    wipe(state.failed)

    for name, module in self:IterateModules() do
        if not self:IsModuleSupported(name) then
            module:SetEnabledState(false)
            state.skipped[#state.skipped + 1] = name
        elseif not self.Client.verified then
            guard(module, name)
        end
    end
    table.sort(state.skipped)

    -- the modules are enabled after this function returns, so report later
    if not self.Client.verified and C_Timer and C_Timer.After then
        C_Timer.After(3, printSummary)
    end
end

local function listLine(label, names)
    if #names > 0 then
        print(PREFIX, label .. " (" .. #names .. "): " .. table.concat(names, ", "))
    end
end

function SUI:CompatCommand(message)
    local command, argument = (message or ""):match("^(%S*)%s*(.-)%s*$")
    command = command:lower()
    local store = compatStore()

    if (command == "on" or command == "off") and argument ~= "" and store then
        store.override[argument] = command == "on"
        print(PREFIX, ("%s is now forced %s. /reload to apply."):format(argument, command))
    elseif command == "reset" and store then
        wipe(store.override)
        store.failures[self.Client.id] = nil
        print(PREFIX, "Compatibility overrides and recorded errors for this client were cleared. /reload to apply.")
    else
        print(PREFIX, ("Client: %s%s"):format(self.Client.name, self.Client.verified and "" or " (guarded mode)"))
        listLine("Not available on this client", state.skipped)
        listLine("Switched off after errors this session", state.failed)
        local recorded = store and store.failures[self.Client.id]
        if recorded then
            for name, info in pairs(recorded) do
                print(PREFIX, name .. ": " .. tostring(info.error):gsub("\n.*", ""))
            end
        end
        print(PREFIX, "/suicompat on <module or group>, /suicompat off <module or group>, /suicompat reset")
    end
end

SLASH_SUICOMPAT1 = "/suicompat"
SlashCmdList["SUICOMPAT"] = function(message)
    SUI:CompatCommand(message)
end

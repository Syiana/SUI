--[[
    SUI - Core/Client.lua

    Works out which WoW client SUI is running on.

    Every client sets WOW_PROJECT_ID (Forever: Blizzard_ProjectConstants/Camelot), so it is compared with the project
    constants each client defines. The interface number is only a fallback for builds that do not define them.

    SUI.Client.id        "retail" | "forever" | "era" | "tbc" | "wrath" | "cata" | "mists" | "unknown"
                         "era" is the Classic Era client; it also hosts the Hardcore and Season of Discovery realms.
    SUI.Client.mainline  retail + forever (the same modern UI code base)
    SUI.Client.classic   era, tbc, wrath, cata, mists
    SUI.Client.verified  the clients SUI is developed against (mainline). On every other client SUI runs "guarded":
                         see Core/Compat.lua.
]]

local PROJECTS = {
    { "retail", "WOW_PROJECT_MAINLINE" },
    { "forever", "WOW_PROJECT_CAMELOT" },
    { "mists", "WOW_PROJECT_MISTS_CLASSIC" },
    { "cata", "WOW_PROJECT_CATACLYSM_CLASSIC" },
    { "wrath", "WOW_PROJECT_WRATH_CLASSIC" },
    { "tbc", "WOW_PROJECT_BURNING_CRUSADE_CLASSIC" },
    { "era", "WOW_PROJECT_CLASSIC" },
}

local NAMES = {
    retail = "Retail",
    forever = "Forever",
    era = "Classic Era / Hardcore",
    tbc = "TBC Classic",
    wrath = "Wrath Classic",
    cata = "Cataclysm Classic",
    mists = "MoP Classic",
    unknown = "Unknown client",
}

local function detect()
    for _, entry in ipairs(PROJECTS) do
        local value = _G[entry[2]]
        if value ~= nil and WOW_PROJECT_ID == value then
            return entry[1]
        end
    end

    -- shortcut: the interface number, for builds that do not define the project constants
    local interface = GetBuildInfo and select(4, GetBuildInfo()) or 0
    if interface >= 100000 then
        return "retail"
    elseif interface >= 16000 and interface < 20000 then
        return "forever" -- Forever 1.60.x
    end
    return ({ [1] = "era", [2] = "tbc", [3] = "wrath", [4] = "cata", [5] = "mists" })[math.floor(interface / 10000)] or "unknown"
end

local id = detect()

SUI.Client = {
    id = id,
    name = NAMES[id],
    retail = id == "retail",
    forever = id == "forever",
    era = id == "era",
    tbc = id == "tbc",
    wrath = id == "wrath",
    cata = id == "cata",
    mists = id == "mists",
    mainline = id == "retail" or id == "forever",
    classic = id == "era" or id == "tbc" or id == "wrath" or id == "cata" or id == "mists",
}
SUI.Client.verified = SUI.Client.mainline

--- True when SUI runs on one of the given clients, e.g. SUI:IsClient("era", "tbc").
function SUI:IsClient(...)
    for i = 1, select("#", ...) do
        if select(i, ...) == id then
            return true
        end
    end
    return false
end

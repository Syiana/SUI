SUI = LibStub("AceAddon-3.0"):NewAddon("SUI", "AceEvent-3.0", "AceComm-3.0", "AceSerializer-3.0")
local addonName, addon = ...

SUI.BlizzardFonts = SUI.BlizzardFonts or {
    standard = STANDARD_TEXT_FONT,
    chat = (ChatFontNormal and select(1, ChatFontNormal:GetFont())) or "Fonts\\FRIZQT__.TTF"
}
SUI.ChatFontObject = SUI.ChatFontObject or CreateFont("SUIChatFontNormal")

if ChatFontNormal and SUI.ChatFontObject and not SUI.ChatFontObject.__suiInitialized then
    SUI.ChatFontObject:SetFontObject(ChatFontNormal)
    SUI.ChatFontObject.__suiInitialized = true
end

function SUI:GetClassColor(class)
    if not class then
        return nil
    end

    if C_ClassColor and C_ClassColor.GetClassColor then
        local ok, color = pcall(C_ClassColor.GetClassColor, class)
        if ok and color then
            return color
        end
    end

    local ok, color = pcall(function()
        return RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
    end)
    return ok and color or nil
end

-- Blizzard's backdrop code does arithmetic on GetWidth()/GetHeight(). Both are secret numbers for a frame whose
-- anchoring is secret, and run tainted by SUI that throws on every resize. Call this before SetBackdrop on a
-- BackdropTemplate frame anchored to a Blizzard frame: the texture update waits until the size is readable again.
local function setupBackdropCoordinates(self)
    if canaccessvalue and (not canaccessvalue(self:GetWidth()) or not canaccessvalue(self:GetHeight())) then
        return
    end

    BackdropTemplateMixin.SetupTextureCoordinates(self)
end

function SUI:GuardBackdrop(frame)
    frame.SetupTextureCoordinates = setupBackdropCoordinates
    return frame
end

C_AddOns.DisableAddOn('LortiUI')
C_AddOns.DisableAddOn('UberUI')

local defaults = {
    profile = {
        install = false,
        reset = false,
        general = {
            theme = 'Dark',
            font = [[Interface\Addons\SUI\Media\Fonts\Prototype.ttf]],
            texture = [[Interface\Addons\SUI\Media\Textures\Status\Smooth.blp]],
            color = { r = 0, g = 0, b = 0, a = 1 },
            automation = {
                delete = true,
                decline = false,
                repair = 'Default',
                sell = true,
                stackbuy = true,
                invite = false,
                release = false,
                resurrect = false,
                cinematic = false
            },
            cosmetic = {
                afkscreen = true,
                talkhead = false,
                errors = false
            },
            display = {
                ilvl = true,
                fps = true,
                ms = true,
                movementSpeed = false
            }
        },
        unitframes = {
            style = 'Default',
            classcolor = true,
            factioncolor = true,
            pvpbadge = false,
            combaticon = false,
            hitindicator = false,
            totemicons = true,
            classbar = true,
            cornericon = true,
            player = {
                size = 1
            },
            target = {
                size = 1
            },
            personalbar = {
                style = 'Custom',
                texture = [[Interface\Addons\SUI\Media\Textures\Status\Flat.blp]],
                width = 130,
                height = 14,
                manaheight = 8
            },
            buffs = {
                mode = 'purgeable',
                size = 18,
                collapse = false,
                durationtext = true,
                textsize = 12,
                durationoffset = 5,
                countx = -1,
                county = -2,
                perrow = 7,
                targetx = 0,
                targety = 0,
                targettextsize = 10
            },
            debuffs = {
                mode = 'all',
                size = 18,
                durationtext = true,
                textsize = 12,
                durationoffset = 5,
                countx = -1,
                county = -2,
                perrow = 7,
                targetx = 0,
                targety = 0,
                targettextsize = 10
            }
        },
        nameplates = {
            style = 'Default',
            texture = [[Interface\Addons\SUI\Media\Textures\Status\Smooth.blp]],
            arenanumber = true,
            totemicons = true,
            healthtext = true,
            server = true,
            color = true,
            casttime = true,
            stackingmode = false,
            height = 2,
            width = 1,
            decimals = 0,
            debuffs = false,
            focusHighlight = false,
            colors = true,
            npccolors = {
                -- Mists of Tirna Scithe
                { id = 164921, name = 'Drust Harvester',         color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 166275, name = 'Mistveil Shaper',         color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 166299, name = 'Mistveil Tender',         color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 167111, name = 'Spinemaw Staghorn',       color = { r = 0, g = 0.55, b = 1, a = 1 } },

                -- The Necrotic Wake
                { id = 166302, name = 'Corpse Harvester',        color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 165137, name = 'Zolramus Gatekeeper',     color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 163128, name = 'Zolramus Sorcerer',       color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 163618, name = 'Zolramus Necromancer',    color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 163126, name = 'Brittlebone Mage',        color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 165919, name = 'Skeletal Marauder',       color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 165824, name = 'Nar\'zudah',              color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 173016, name = 'Corpse Collector',        color = { r = 0, g = 0.55, b = 1, a = 1 } },

                -- Siege of Boralus
                { id = 129370, name = 'Irontide Waveshaper',     color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 128969, name = 'Ashvane Commander',       color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 135241, name = 'Bilge Rat Pillager',      color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 129367, name = 'Bilge Rat Tempest',       color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 144071, name = 'Irontide Waveshaper',     color = { r = 0, g = 0.55, b = 1, a = 1 } },

                -- The Stonevault
                { id = 212389, name = 'Cursedheart Invader',     color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 212453, name = 'Ghastly Voidsoul',        color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 213338, name = 'Forgebound Mender',       color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 221979, name = 'Void Bound Howler',       color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 214350, name = 'Turned Speaker',          color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 214066, name = 'Cursedforge Stoneshaper', color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 224962, name = 'Cursedforge Mender',      color = { r = 0, g = 0.55, b = 1, a = 1 } },

                -- The Dawnbreaker
                { id = 213892, name = 'Nightfall Shadowmage',    color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 214762, name = 'Nightfall Commander',     color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 210966, name = 'Sureki Webmage',          color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 213893, name = 'Nightfall Darkcaster',    color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 213932, name = 'Sureki Militant',         color = { r = 0, g = 0.55, b = 1, a = 1 } },

                -- Grim Batol
                { id = 224219, name = 'Twilight Earthcaller',    color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 40167,  name = 'Twilight Beguiler',       color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 224271, name = 'Twilight Warlock',        color = { r = 0, g = 0.55, b = 1, a = 1 } },

                -- Ara-Kara
                { id = 216293, name = 'Trilling Attendant',      color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 217531, name = 'Ixin',                    color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 218324, name = 'Nakt',                    color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 217533, name = 'Atik',                    color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 223253, name = 'Bloodstained Webmage',    color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 216340, name = 'Sentry Stagshell',        color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 220599, name = 'Bloodstained Webmage',    color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 216364, name = 'Blood Overseer',          color = { r = 0, g = 0.55, b = 1, a = 1 } },

                -- City of Threads
                { id = 220195, name = 'Sureki Silkbinder',       color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 220196, name = 'Herald Of Ansurek',       color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 219984, name = 'Xephitik',                color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 223844, name = 'Covert Webmancer',        color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 224732, name = 'Covert Webmancer',        color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 216339, name = 'Sureki Unnaturaler',      color = { r = 0, g = 0.55, b = 1, a = 1 } },
                { id = 221102, name = 'Elder Shadeweaver',       color = { r = 0, g = 0.55, b = 1, a = 1 } },
            }
        },
        raidframes = {
            texture = [[Interface\Addons\SUI\Media\Textures\Status\Flat.blp]],
            alwaysontop = false,
            size = false,
            raidscale = 1,
            partyscale = 1,
            height = 75,
            width = 100,
        },
        actionbar = {
            buttons = {
                key = true,
                macro = true,
                range = true,
                flash = false,
                size = 12
            },
            menu = {
                micromenu = 'show',
                bagbar = 'show'
            },
            bars = {
                bar1 = false,
                bar2 = false,
                bar3 = false,
                bar4 = false,
                bar5 = false,
                bar6 = false,
                bar7 = false,
                bar8 = false,
                petbar = false,
                stancebar = false
            }
        },
        castbars = {
            style = 'Custom',
            timer = true,
            icon = true,
            targetCastbar = true,
            focusCastbar = true,
            focusSize = 1,
            targetSize = 1,
            targetOnTop = false,
            focusOnTop = false
        },
        tooltip = {
            style = 'Custom',
            lifeontop = true,
            mouseanchor = false,
            hideincombat = false
        },
        buffs = {
            buff = {
                size = 32,
                padding = 2,
                icons = 10
            },
            debuff = {
                size = 34,
                padding = 2,
                icons = 10
            }
        },
        chat = {
            style = 'Modern',
            styleversion = 2,
            top = true,
            link = true,
            copy = true,
            friendlist = true,
            quickjoin = true,
            looticons = true,
            roleicons = true,
            settings = {
                color = { 0.88, 0.74, 0.36 },
                tooltips = true,
                smooth = true,
                fade = {
                    enabled = true,
                    click = false,
                    out_delay = 60
                },
                buttons = {
                    up_and_down = false
                },
                chat = {
                    alpha = 0.4,
                    x_padding = 8,
                    y_padding = 0,
                    font = {
                        name = nil,
                        size = 12,
                        shadow = true,
                        outline = false
                    }
                },
                dock = {
                    alpha = 0.8,
                    fade = {
                        enabled = true
                    }
                },
                edit = {
                    alpha = 0.8,
                    position = "top",
                    offset = 32,
                    font = {
                        name = nil,
                        size = 12,
                        shadow = true,
                        outline = true
                    }
                }
            }
        },
        maps = {
            minimapsize = 1,
            style = 'Default',
            small = false,
            opacity = 1,
            coords = true,
            minimap = true,
            clock = true,
            date = false,
            garrison = true,
            tracking = false,
            buttons = true,
            expansionbutton = false,
        },
        misc = {
            safequeue = true,
            tabbinder = false,
            pulltimer = false,
            interrupt = false,
            dampening = true,
            arenanameplate = false,
            surrender = false,
            losecontrol = false,
            repbar = false,
            menubutton = true,
            dragonflying = true,
        },
        edit = {
            statsframe = {
                point = 'BOTTOMLEFT',
                x = 5,
                y = 3
            },
            queueicon = {
                point = 'CENTER',
                x = 0,
                y = 0
            },
        },
    }
}

function SUI:OnInitialize()
    -- SUI DB Reset 10.0
    -- Also check _Install.lua for the next reset!
    if (SUIDB and not SUIDB.profiles.Default.reset) then
        SUIDB = {}
        print(
            '|cffea00ffS|r|cff00a2ffUI|r: |cffff0000You had a broken database from a previous version of SUI, unfortunately we had to reset the profile.|r')
    end

    -- Database
    self.db = LibStub("AceDB-3.0"):New("SUIDB", defaults, true)

    -- Normalize legacy chat style values so the config dropdown stays in sync.
    if self.db.profile.chat then
        if self.db.profile.chat.styleversion ~= 2 then
            if self.db.profile.chat.style == "SUI" or self.db.profile.chat.style == "Custom" then
                self.db.profile.chat.style = "Modern"
            end
            self.db.profile.chat.styleversion = 2
        end

        if self.db.profile.chat.style ~= "Default" and self.db.profile.chat.style ~= "Custom" and self.db.profile.chat.style ~= "Modern" then
            self.db.profile.chat.style = defaults.profile.chat.style
        end

        local chatFont = self.db.profile.chat.settings and self.db.profile.chat.settings.chat and self.db.profile.chat.settings.chat.font
        if chatFont and chatFont.name == "" then
            chatFont.name = nil
        end
    end

    -- Colors
    local _, class = UnitClass("player")
    local classColor = self:GetClassColor(class) or { r = 1, g = 1, b = 1 }
    local customColor = self.db.profile.general.color
    local themes = {
        Blizzard = nil,
        Dark = { 0.3, 0.3, 0.3 },
        Class = { classColor.r, classColor.g, classColor.b },
        Custom = { customColor.r, customColor.g, customColor.b },
    }
    local theme = themes[self.db.profile.general.theme]

    self.Theme = {
        Register = function(n, f)
            --print('register')
            --if (self.Theme.Frames[n]) then f(true, self.Theme.Data) end
        end,
        Update = function()
            -- print("update")
            for n, f in pairs(self.Theme.Frames) do
                -- print(n)
                f(false, self.Theme.Data)
            end
        end,
        Data = function()
            return {
                style = self.db.profile.general.theme,
                color = self.db.profile.general.color
            }
        end,
        Frames = {
            Tooltip = function() end
        }
    }

    function self:Color(sub, alpha)
        if (theme) then
            if not (alpha) then alpha = 1 end
            local color = { 0, 0, 0, alpha }
            for key, value in pairs(theme) do
                if (sub) then color[key] = value - sub else color[key] = value end
            end
            return color
        end
    end

    -- SUI Version check
    local currentVersion = C_AddOns.GetAddOnMetadata(addonName, "version")

    local function GetDefaultCommChannel()
        if IsInRaid() then
            return IsInRaid(LE_PARTY_CATEGORY_INSTANCE) and "INSTANCE_CHAT" or "RAID"
        elseif IsInGroup() then
            return IsInGroup(LE_PARTY_CATEGORY_INSTANCE) and "INSTANCE_CHAT" or "PARTY"
        elseif IsInGuild() then
            return "GUILD"
        else
            return "YELL"
        end
    end

    function self:ReceiveVersion(_, version, _, sender)
        if not SUI.db.profile.new_version then
            if (version > currentVersion) then
                print("|cffff00d5S|r|cff027bffUI|r:",
                    "A newer version is available. If you experience any errors or bugs, updating is highly recommended.")

                SUI.db.profile.new_version = version
            end
        elseif (SUI.db.profile.new_version == currentVersion) or (SUI.db.profile.new_version <= currentVersion) then
            SUI.db.profile.new_version = false
        end
    end

    function self:SendVersion(channel)
        -- Forever restricts some player-to-player messaging from instances.
        -- Version discovery is cosmetic, so skip it while inside an instance.
        local inInstance = IsInInstance()
        if inInstance then
            return
        end

        self:SendCommMessage("SUIVersion", currentVersion, channel or GetDefaultCommChannel())
    end

    self:RegisterComm("SUIVersion", "ReceiveVersion")
    self:RegisterEvent("ZONE_CHANGED_NEW_AREA", function()
        self:SendVersion()
        if IsInGuild() then self:SendVersion("GUILD") end
    end)
    C_Timer.After(30, function()
        self:SendVersion()
        if IsInGuild() then self:SendVersion("GUILD") end
        self:SendVersion("YELL")
    end)

    if (SUI.db.profile.new_version and SUI.db.profile.new_version > currentVersion) then
        print("|cffff00d5S|r|cff027bffUI|r:",
            "A newer version is available. If you experience any errors or bugs, updating is highly recommended.")
    end

    function self:GetFramePath(path)
        if type(path) ~= "string" then
            return nil
        end

        local frame = _G
        for part in path:gmatch("[^%.]+") do
            local key, index = part:match("^([%w_]+)%[(%d+)%]$")
            if key then
                frame = frame and frame[key]
                frame = frame and frame[tonumber(index)]
            else
                frame = frame and frame[part]
            end
            if not frame then
                return nil
            end
        end

        return frame
    end

    function self:SkinPath(path, customColor, isTable)
        return self:Skin(self:GetFramePath(path), customColor, isTable)
    end

    function self:Skin(frame, customColor, isTable)
        SUI_forbiddenFrames = {
            ["CalendarCreateEventIcon"] = true,
            ["FriendsFrameIcon"] = true,
            ["MacroFramePortrait"] = true,
            ["QuestFrameDetailPanelBg"] = true,
            ["StaticPopup1AlertIcon"] = true,
            ["StaticPopup2AlertIcon"] = true,
            ["StaticPopup3AlertIcon"] = true,
            ["PVPReadyDialogBackground"] = true,
            ["LFGDungeonReadyDialogBackground"] = true,
        }

        -- Several Blizzard frames are load-on-demand and are absent on Forever.
        -- Add their protected regions only when the frame/region actually exists.
        local function addForbiddenRegion(owner, index)
            if not owner or not owner.GetRegions then
                return
            end

            local region = select(index, owner:GetRegions())
            if region then
                SUI_forbiddenFrames[region] = true
                local regionName = region.GetName and region:GetName()
                if regionName then
                    SUI_forbiddenFrames[regionName] = true
                end
            end
        end

        addForbiddenRegion(GossipFrame, 3)
        addForbiddenRegion(DressUpFrame, 3)
        addForbiddenRegion(ChatFrame1EditBox, 2)
        addForbiddenRegion(ChatFrame2EditBox, 2)
        addForbiddenRegion(ChatFrame3EditBox, 2)
        addForbiddenRegion(ChatFrame4EditBox, 2)
        addForbiddenRegion(ChatFrame5EditBox, 2)
        addForbiddenRegion(ChatFrame6EditBox, 2)
        addForbiddenRegion(ChatFrame7EditBox, 2)
        addForbiddenRegion(TradeFrame and TradeFrame.RecipientOverlay, 1)
        addForbiddenRegion(LFGListInviteDialog, 4)

        if (frame) then
            if not (isTable) then
                if frame.GetRegions then
                    for _, v in pairs({ frame:GetRegions() }) do
                        if (not SUI_forbiddenFrames[v:GetName()]) and (not SUI_forbiddenFrames[v]) then
                            if v:GetObjectType() == "Texture" then
                                if (customColor) then
                                    if v.SetDesaturated then
                                        v:SetDesaturated(true)
                                    end
                                    v:SetVertexColor(unpack(SUI:Color(.15)))
                                else
                                    if v.SetDesaturated then
                                        v:SetDesaturated(true)
                                    end
                                    v:SetVertexColor(.15, .15, .15)
                                end
                            end
                        end
                    end
                elseif frame.GetObjectType and frame:GetObjectType() == "Texture" then
                    if (customColor) then
                        if frame.SetDesaturated then
                            frame:SetDesaturated(true)
                        end
                        frame:SetVertexColor(unpack(SUI:Color(.15)))
                    else
                        if frame.SetDesaturated then
                            frame:SetDesaturated(true)
                        end
                        frame:SetVertexColor(.15, .15, .15)
                    end
                end
            else
                for _, v in pairs(frame) do
                    if (v) then
                        if (customColor) then
                            if v.SetDesaturated then
                                v:SetDesaturated(true)
                            end
                            v:SetVertexColor(unpack(SUI:Color(.15)))
                        else
                            if v.SetDesaturated then
                                v:SetDesaturated(true)
                            end
                            v:SetVertexColor(.15, .15, .15)
                        end
                    end
                end
            end
        end
    end
end

function SUI:LSB_Helper(LSBList, LSBHash)
    local list = {}
    for index, name in pairs(LSBList) do
        list[index] = {}
        for k, v in pairs(LSBHash) do
            if (name == k) then
                list[index] = {
                    text = name,
                    value = v
                }
            end
        end
    end
    return list
end

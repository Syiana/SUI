local Module = SUI:NewModule("Maps.Hide")

function Module:OnEnable()
    local db = SUI.db.profile.maps

    local sexyMapLoaded = false
    if C_AddOns and C_AddOns.IsAddOnLoaded then
        sexyMapLoaded = C_AddOns.IsAddOnLoaded("SexyMap")
    elseif IsAddOnLoaded then
        sexyMapLoaded = IsAddOnLoaded("SexyMap")
    end

    if sexyMapLoaded then
        return
    end

    local function hideFrame(frame, unregisterEvents)
        if not frame then
            return
        end

        if unregisterEvents and frame.UnregisterAllEvents then
            frame:UnregisterAllEvents()
        end

        if frame.Hide then
            frame:Hide()
        end
    end

    local function hideMinimapElements()
        if not db.date then
            hideFrame(GameTimeFrame, true)
        end

        if not db.tracking then
            local tracking = MinimapCluster and MinimapCluster.Tracking
            if tracking then
                hideFrame(tracking.Button, true)
                hideFrame(tracking.Background)
            end

            -- Classic Era: a single MiniMapTracking frame (Blizzard_Minimap/Classic/MinimapTracking_Simple.xml) that
            -- Blizzard re-shows on every MINIMAP_UPDATE_TRACKING
            if MiniMapTracking then
                hideFrame(MiniMapTracking)
                if not MiniMapTracking.SUIHideHooked then
                    MiniMapTracking.SUIHideHooked = true
                    MiniMapTracking:HookScript("OnShow", function(self)
                        if not db.tracking then
                            self:Hide()
                        end
                    end)
                end
            end
        end

        if not db.clock then
            hideFrame(TimeManagerClockButton)
            hideFrame(TimeManagerClockTicker)
        end

        -- This border exists on some Retail minimap layouts, but not on Forever.
        local minimapBorder = MinimapCluster and MinimapCluster.BorderTop
        hideFrame(minimapBorder)
    end

    -- Run now and again after Blizzard's minimap modules finish loading.
    hideMinimapElements()

    local hide = CreateFrame("Frame")
    hide:RegisterEvent("ADDON_LOADED")
    hide:RegisterEvent("PLAYER_LOGIN")
    hide:RegisterEvent("PLAYER_ENTERING_WORLD")
    hide:RegisterEvent("VARIABLES_LOADED")
    hide:SetScript("OnEvent", hideMinimapElements)
end

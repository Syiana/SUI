local Module = SUI:NewModule("Skins.NamePlates");

-- The level badge and the selection highlight of Blizzard's nameplates (gold on Forever). The health bar itself is
-- styled by NamePlates.Core.

local function paint(texture)
    if not texture or not texture.SetVertexColor then
        return
    end
    if texture.SetDesaturated then
        texture:SetDesaturated(true)
    end
    texture:SetVertexColor(unpack(SUI:Color(0.15)))
end

-- The selection border is tinted white/orange by Blizzard (target/focus); only the gold of its atlas is taken away.
local function desaturate(texture)
    if texture and texture.SetDesaturated then
        texture:SetDesaturated(true)
    end
end

local function skinSelection(owner)
    if owner and type(owner.UpdateSelectionBorder) == "function" and not owner.suiSelectionHooked then
        owner.suiSelectionHooked = true
        hooksecurefunc(owner, "UpdateSelectionBorder", function(self)
            desaturate(self.selectedBorder)
        end)
    end
    desaturate(owner and owner.selectedBorder)
end

local function skinNamePlate(unit)
    local plate = C_NamePlate and C_NamePlate.GetNamePlateForUnit(unit)
    local frame = plate and plate.UnitFrame
    if not frame or (frame.IsForbidden and frame:IsForbidden()) then
        return
    end

    local level = frame.PlayerLevelDiffFrame
    if level then
        paint(level.playerLevelDiffIcon)
        skinSelection(level)
    end

    local container = frame.HealthBarsContainer
    skinSelection(container and container.healthBar)
end

function Module:OnEnable()
    if not SUI:Color() then
        return
    end

    local events = CreateFrame("Frame")
    events:RegisterEvent("NAME_PLATE_UNIT_ADDED")
    events:SetScript("OnEvent", function(_, _, unit)
        -- after Blizzard has set the plate up
        C_Timer.After(0, function()
            skinNamePlate(unit)
        end)
    end)
end

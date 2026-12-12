local Module = SUI:NewModule("Skins.NamePlates");

-- The bevelled frame around the health bar (healthBar.bgTexture), the level badge and the selection highlight of Blizzard's
-- nameplates (silver/gold on Forever). The bar fill itself is styled by NamePlates.Core.

local function paint(texture)
    if not texture or not texture.SetVertexColor then
        return
    end
    if texture.SetDesaturated then
        texture:SetDesaturated(true)
    end
    texture:SetVertexColor(unpack(SUI:Color(0.15)))
end

-- The selection border is tinted white (target) or orange (focus) by Blizzard. The target border is painted dark like the
-- rest of the theme, the focus border keeps its colour so that it stays recognisable.
local function darken(texture)
    if not texture or not texture.SetVertexColor then
        return
    end
    if texture.SetDesaturated then
        texture:SetDesaturated(true)
    end
    local r, g, b = 1, 1, 1
    if texture.GetVertexColor then
        local cr, cg, cb = texture:GetVertexColor()
        if cr then
            r, g, b = cr, cg, cb
        end
    end
    if r > 0.9 and g > 0.9 and b > 0.9 then
        texture:SetVertexColor(unpack(SUI:Color(0.15)))
    end
end

local function skinSelection(owner)
    if owner and type(owner.UpdateSelectionBorder) == "function" and not owner.suiSelectionHooked then
        owner.suiSelectionHooked = true
        hooksecurefunc(owner, "UpdateSelectionBorder", function(self)
            paint(self.bgTexture)
            darken(self.selectedBorder)
        end)
    end
    paint(owner and owner.bgTexture)
    darken(owner and owner.selectedBorder)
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

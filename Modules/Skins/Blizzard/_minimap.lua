local Module = SUI:NewModule("Skins.Minimap");

local function paint(texture)
    if not texture or not texture.SetVertexColor then
        return
    end
    if texture.SetDesaturated then
        texture:SetDesaturated(true)
    end
    texture:SetVertexColor(unpack(SUI:Color(0.15)))
end

function Module:OnEnable()
    if (SUI:Color()) then
        local compass = MinimapCompassTexture
        if compass then
            if compass.SetDesaturated then compass:SetDesaturated(true) end
            if compass.SetVertexColor then
                compass:SetVertexColor(unpack(SUI:Color(0.2)))
            end
        end

        -- zone name / clock header and the calendar button draw their frames as StateTexture/AddTexture
        local cluster = MinimapCluster
        local zoneText = cluster and cluster.ZoneTextButton
        if zoneText then
            paint(zoneText.StateTexture)
            paint(zoneText.AddTexture)
        end
        if GameTimeFrame then
            paint(GameTimeFrame.StateTexture)
            paint(GameTimeFrame.AddTexture)
        end

        -- day/night indicator (Forever): its ring is an anonymous overlay texture, the sun/moon icon is .Background
        local diel = cluster and cluster.DielFrame
        if diel and diel.GetRegions then
            for _, region in ipairs({ diel:GetRegions() }) do
                if region ~= diel.Background and region.GetObjectType and region:GetObjectType() == "Texture" then
                    paint(region)
                end
            end
        end
    end
end

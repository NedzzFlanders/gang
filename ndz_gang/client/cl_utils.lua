ESX = exports["es_extended"]:getSharedObject()

-- playerFaction = nil
FactionBlips = {}


-- 🔌 Initialisation ESX
Citizen.CreateThread(function()
    while ESX.GetPlayerData().faction == nil do Citizen.Wait(100) end
    data = ESX.GetPlayerData()
    playerFaction = data.faction.name
	playerGrade = data.faction.grade_name
	PlayerData = ESX.GetPlayerData()
    RefreshFactionBlips()
end)

RegisterNetEvent('esx:setFaction')
AddEventHandler('esx:setFaction', function(faction)
    playerFaction = faction.name
	playerGrade = faction.grade_name -- 👈 grade textuel (ex: "boss", "recrue")
    RefreshFactionBlips()
end)

-- 📍 Crée les blips avec couleur du faction
function RefreshFactionBlips()
    for _, blip in pairs(FactionBlips) do RemoveBlip(blip) end
    FactionBlips = {}

    if playerFaction and Config.FactionZones[playerFaction] then
        local zones = Config.FactionZones[playerFaction]

        for _, zone in pairs(zones) do
            if zone.coords and zone.blip then
                local blip = AddBlipForCoord(zone.coords)
                SetBlipSprite(blip, zone.blip.sprite or 1)
                SetBlipScale(blip, zone.blip.scale or 0.8)
                SetBlipColour(blip, zone.blip.color or 0)
                BeginTextCommandSetBlipName("STRING")
                AddTextComponentString(zone.blip.label or "Zone de Gang")
                EndTextCommandSetBlipName(blip)
                table.insert(FactionBlips, blip)
            end
        end
    end
end

-- 📍 Blips globaux (toujours visibles)
Citizen.CreateThread(function()
    for factionName, FactionData in pairs(Config.FactionZones) do
        if FactionData.FactionBlip then
            local blip = AddBlipForCoord(FactionData.FactionBlip.coords)
            SetBlipSprite(blip, FactionData.FactionBlip.sprite or 1)
            SetBlipScale(blip, FactionData.FactionBlip.scale or 0.8)
            SetBlipColour(blip, FactionData.FactionBlip.color or 0)
            SetBlipAsShortRange(blip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(FactionData.FactionBlip.name or FactionData.Label or "Quartier")
            EndTextCommandSetBlipName(blip)			
        end
		
	   if FactionData.FactionZoneBlip then
		    local zoneblip = AddBlipForRadius(FactionData.FactionZoneBlip.coords.x, FactionData.FactionZoneBlip.coords.y, FactionData.FactionZoneBlip.coords.z, FactionData.FactionZoneBlip.Radius)
			SetBlipSprite(zoneblip, FactionData.FactionZoneBlip.ZoneBlipSprite)
			SetBlipColour(zoneblip, FactionData.FactionZoneBlip.ZoneBlipColour)
			SetBlipAlpha(zoneblip, FactionData.FactionZoneBlip.ZoneBlipAlpha)
		end
    end
end)


function DrawFactionMarker(zone)
    -- if zone.marker then
        DrawMarker(
            zone.marker.type,
            zone.coords.x, zone.coords.y, zone.coords.z - 1.0,
            0.0, 0.0, 0.0,
            0.0, 0.0, 0.0,
            zone.marker.size.x, zone.marker.size.y, zone.marker.size.z,
            zone.marker.color[1], zone.marker.color[2], zone.marker.color[3], zone.marker.color[4],
            zone.marker.bobUp,
            zone.marker.rotate,
            2, nil, nil, false)
    -- else
        -- print("^1DrawFactionMarker: marker manquant pour zone^7")
    -- end
end

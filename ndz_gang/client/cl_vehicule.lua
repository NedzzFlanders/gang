ESX = exports["es_extended"]:getSharedObject()

-- 🗺️ Menu Spawn vehicule
function OpenCarMenu()
    local FactionData = Config.FactionZones[playerFaction]
    if not FactionData then return end

    local grade = PlayerData.faction.grade_name
    local vehicles = FactionData.cars[grade] or {}

    local color = FactionData.headerColor or {0, 0, 0}
    local CarMenu = {
        Base = { 
            Title = "Garage "..FactionData.Label, 
            Header = {"commonmenu", "interaction_bgd"},
            HeaderColor = color
        },
        Data = { currentMenu = "Véhicules disponibles" },
        Events = {
            onSelected = function(self, _, btn, PMenu, menuData)
                local vehName = btn.value
                local vehLabel = btn.name
                if vehName then
                    SpawnVehicle(vehName, vehLabel)
					CloseMenu(true)
                end
            end,
        },
        Menu = {
            ["Véhicules disponibles"] = {
                b = {}
            }
        }
    }

    for _, vehicle in ipairs(vehicles) do
        table.insert(CarMenu.Menu["Véhicules disponibles"].b, {
            name = vehicle.label,
            value = vehicle.name,
            ask = "→",
            askX = true
        })
    end
     CreateMenu(CarMenu)
end

-- 📌 Spawn véhicule depuis config
function SpawnVehicle(vehicleName, vehicleLabel)
    local FactionData = Config.FactionZones[playerFaction]
    if not FactionData then return end

	local spawnPos = FactionData.garage.spawn.coords
	local heading = FactionData.garage.spawn.heading


    if not IsModelInCdimage(vehicleName) or not IsModelAVehicle(vehicleName) then
        ESX.ShowNotification("~r~Ce véhicule n'existe pas.")
        return
    end

    RequestModel(vehicleName)
    while not HasModelLoaded(vehicleName) do
        Citizen.Wait(10)
    end

    local vehicle = CreateVehicle(GetHashKey(vehicleName), spawnPos.x, spawnPos.y, spawnPos.z, heading, true, false)

    local playerPed = PlayerPedId()
    TaskWarpPedIntoVehicle(playerPed, vehicle, -1)
	SetVehicleMaxMods(vehicle)
    SetVehicleFixed(vehicle)
    SetVehicleDirtLevel(vehicle, 0)
    SetVehicleEngineOn(vehicle, true, true, false)
	
    SetModelAsNoLongerNeeded(vehicleName)

    local plate = GetVehicleNumberPlateText(vehicle)
    TriggerServerEvent("FactionCar:VehicleOut", plate, vehicleLabel, playerFaction)

end

function SetVehicleMaxMods(vehicle)
    local faction = Config.FactionZones[playerFaction]
    if not faction or not faction.cars or not faction.cars.vehicleMods then return end

    local mods = faction.cars.vehicleMods

    local props = {
        modEngine       = mods.modEngine or -1,
        modBrakes       = mods.modBrakes or -1,
        modTransmission = mods.modTransmission or -1,
        modSuspension   = mods.modSuspension or -1,
        modTurbo        = mods.modTurbo or false
    }

    -- Appliquer les mods mécaniques
    ESX.Game.SetVehicleProperties(vehicle, props)

    -- Appliquer couleurs
    if mods.colorPrimary then
        SetVehicleCustomPrimaryColour(vehicle, mods.colorPrimary[1], mods.colorPrimary[2], mods.colorPrimary[3])
    end
    if mods.colorSecondary then
        SetVehicleCustomSecondaryColour(vehicle, mods.colorSecondary[1], mods.colorSecondary[2], mods.colorSecondary[3])
    end
end




-- ❌ Ranger véhicule
function DeleteVehicle()
    local playerPed = PlayerPedId()
    if IsPedInAnyVehicle(playerPed, false) then
        local vehicle = GetVehiclePedIsIn(playerPed, false)

        if DoesEntityExist(vehicle) then
            local plate = GetVehicleNumberPlateText(vehicle) 
            TriggerServerEvent("FactionCar:VehicleIn", plate)

            DeleteEntity(vehicle)
        else
            ESX.ShowNotification("~r~Aucun véhicule à ranger.")
        end
    else
        ESX.ShowNotification("~r~Vous n'êtes pas dans un véhicule.")
    end
end


-- 🎹 Ouvrir le menu avec E
Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        if playerFaction and Config.FactionZones[playerFaction] then
            local FactionData = Config.FactionZones[playerFaction]
            local coords = GetEntityCoords(PlayerPedId())

            -- 🔹 Marker Garage
            if FactionData.garage then
                local distGarage = #(coords - FactionData.garage.coords)
                if distGarage < 15.0 then
                    sleep = 0
                    DrawFactionMarker(FactionData.garage)
                    if distGarage < 2.0 then
                        ESX.ShowHelpNotification("Appuyez sur ~INPUT_CONTEXT~ pour ouvrir le garage")
                        if IsControlJustPressed(0, 38) then
                            OpenCarMenu()
                        end
                    end
                end

                -- 🔹 Marker Delete
                if FactionData.garage.delete then
                    local distDelete = #(coords - FactionData.garage.delete.coords)
                    if distDelete < 15.0 then
                        sleep = 0
                        DrawFactionMarker(FactionData.garage.delete)
                        if distDelete < 2.0 then
                            ESX.ShowHelpNotification("Appuyez sur ~INPUT_CONTEXT~ pour ranger le véhicule")
                            if IsControlJustPressed(0, 38) then
                                DeleteVehicle()
                            end
                        end
                    end
                end
            end
        end
        Citizen.Wait(sleep)
    end
end)

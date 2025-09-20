ESX = exports["es_extended"]:getSharedObject()

local missionActive = false
local currentMission = nil
local missionBlip = nil
local onFoot = false
local carryingBox = false
local vehiclePos = nil
local boxProp = nil
local notificationShown = false

-- 🔹 Lancement de mission
-- 🔹 Lancement de mission
function StartDeliveryMission()
    if not playerFaction then 
        return ESX.ShowNotification("~r~Vous n'avez pas de gang/cartel actif !") 
    end

    FactionConfig = Config.FactionZones[playerFaction]
    if not FactionConfig or not FactionConfig.Delivery then 
        return ESX.ShowNotification("~r~Votre gang/cartel n'a pas de missions de livraison !") 
    end

    if missionActive then 
        return ESX.ShowNotification("~r~Vous avez déjà une mission en cours !") 
    end

    -- 📦 Vérification item requis via serveur
    ESX.TriggerServerCallback("Faction:checkItemRequired", function(hasEnough)
        if not hasEnough then
            return ESX.ShowNotification(("~r~Vous devez avoir au moins %d %s pour commencer une mission !")
                :format(FactionConfig.Delivery.ItemRequired.count, FactionConfig.Delivery.ItemRequired.label))
        end

        -- ✅ Joueur a les caisses → mission lancée
        local playerPed = PlayerPedId()
        local playerVehicle = GetVehiclePedIsIn(playerPed, false)

        if playerVehicle == 0 or GetEntityModel(playerVehicle) ~= GetHashKey(FactionConfig.Delivery.Vehicle.name) then
            return ESX.ShowNotification("~r~Vous devez être dans le véhicule de livraison du gang/cartel !")
        end

        missionActive = true
        carryingBox = false
        onFoot = false
        boxProp = nil
        vehiclePos = nil
        notificationShown = false

        if missionBlip then RemoveBlip(missionBlip) missionBlip = nil end

        local points = FactionConfig.Delivery.Points
        currentMission = points[math.random(1, #points)]

        missionBlip = AddBlipForCoord(currentMission.Item1.x, currentMission.Item1.y, currentMission.Item1.z)
        SetBlipSprite(missionBlip, 1)
        SetBlipColour(missionBlip, 3)
        SetBlipRoute(missionBlip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString("Point de livraison")
        EndTextCommandSetBlipName(missionBlip)

        ESX.ShowNotification("~g~Nouvelle mission de livraison pour " .. FactionConfig.Label .. " !")
    end, FactionConfig.Delivery.ItemRequired.name, FactionConfig.Delivery.ItemRequired.count)
end


-- 🔹 Boucle principale générique
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)
        local isInVehicle = IsPedInAnyVehicle(playerPed, false)

        if missionActive then
            -- Point Item1 (récupération de la caisse)
            local distanceToItem1 = #(playerCoords - vector3(currentMission.Item1.x, currentMission.Item1.y, currentMission.Item1.z))
            if distanceToItem1 < 50.0 then
                DrawMarker(22, currentMission.Item1.x, currentMission.Item1.y, currentMission.Item1.z, 0, 0, 0, 0, 0, 0, 0.5, 0.5, 0.5, 0, 255, 0, 100, true, true, 2, nil, nil, false)
                
                if distanceToItem1 < 5.0 and not onFoot then
                    if not notificationShown then
                        ESX.ShowNotification("~g~Récupérez la " .. FactionConfig.Delivery.ItemRequired.label)
                        notificationShown = true
                    end
                    if not isInVehicle then
                        onFoot = true
                        if missionBlip then RemoveBlip(missionBlip) missionBlip = nil end
                        local playerVehicle = GetVehiclePedIsIn(playerPed, true)
                        if playerVehicle ~= 0 then
                            vehiclePos = GetOffsetFromEntityInWorldCoords(playerVehicle, 0.0, -3.0, 0.5)
                        end
                        if vehiclePos then
                            DrawMarker(1, vehiclePos.x, vehiclePos.y, vehiclePos.z, 0,0,0,0,0,0,1.0,1.0,1.0,0,255,0,150)
                        end
                    end
                end
            end

            -- Récupérer la caisse
            if onFoot and not carryingBox and vehiclePos then
                local distanceToVehicle = #(playerCoords - vehiclePos)
                if distanceToVehicle < 2.0 then
                    ESX.ShowHelpNotification("Appuyez sur ~INPUT_CONTEXT~ pour récupérer la caisse")
                    if IsControlJustReleased(0, 38) then
                        carryingBox = true
                        local model = GetHashKey(FactionConfig.Delivery.Prop)
                        RequestModel(model)
                        while not HasModelLoaded(model) do Citizen.Wait(100) end
                        boxProp = CreateObject(model, playerCoords.x, playerCoords.y, playerCoords.z, true, true, true)
                        AttachEntityToEntity(boxProp, playerPed, GetPedBoneIndex(playerPed, 28422), 0.0, 0.0, -0.55, 0.0, 0.0, 90.0, true, false, false, true, 1, true)
                        RequestAnimDict("anim@heists@box_carry@")
                        while not HasAnimDictLoaded("anim@heists@box_carry@") do Citizen.Wait(100) end
                        TaskPlayAnim(playerPed, "anim@heists@box_carry@", "idle", 3.0, 3.0, -1, 49, 0, false, false, false)

                        -- Blip livraison
                        missionBlip = AddBlipForCoord(currentMission.Item2.x, currentMission.Item2.y, currentMission.Item2.z)
                        SetBlipSprite(missionBlip, 1)
                        SetBlipColour(missionBlip, 3)
                        SetBlipRoute(missionBlip, true)
                        BeginTextCommandSetBlipName("STRING")
                        AddTextComponentString("Point de livraison")
                        EndTextCommandSetBlipName(missionBlip)
                    end
                end
            end

            -- Point Item2 (livraison)
            if carryingBox then
			local factionName = playerFaction or (ESX.GetPlayerData().faction and ESX.GetPlayerData().faction.name)
                local distanceToItem2 = #(playerCoords - vector3(currentMission.Item2.x, currentMission.Item2.y, currentMission.Item2.z))
                if distanceToItem2 < 50.0 then
                    DrawMarker(22, currentMission.Item2.x, currentMission.Item2.y, currentMission.Item2.z, 0,0,0,0,0,0,0.5,0.5,0.5,0,255,0,100,true,true,2,nil,nil,false)
                    if distanceToItem2 < 2.0 then
                        ESX.ShowHelpNotification("Appuyez sur ~INPUT_CONTEXT~ pour livrer la caisse")
						if IsControlJustReleased(0, 38) then
							carryingBox = false
							missionActive = false

							local factionName = playerFaction or (ESX.GetPlayerData().faction and ESX.GetPlayerData().faction.name)

							-- 📦 Retirer 1 caisse côté serveur
							ESX.TriggerServerCallback("Faction:removeDeliveryItem", function(success, remaining)
								if not success then
									ESX.ShowNotification("~r~Erreur : pas assez de caisses pour continuer !")
									StopDeliveryMission()
									return
								end

								TriggerServerEvent('Faction:completeMission', factionName)

								if boxProp then 
									DeleteObject(boxProp) 
									boxProp = nil 
								end
								ClearPedTasks(playerPed)

								if missionBlip then
									RemoveBlip(missionBlip)
									missionBlip = nil
								end

								if remaining > 0 then
									NextDeliveryMission()
								else
									ESX.ShowNotification("~r~Vous n'avez plus de caisses, mission terminée.")
									StopDeliveryMission()
								end
							end, FactionConfig.Delivery.ItemRequired.name)
						end
                    end
                end
            end
        end
    end
end)


--  ##########################################################################
--  ##########################################################################
--  ############ Fonction pour lancer une mission de livraison ###############
--  ##########################################################################
--  ##########################################################################

function NextDeliveryMission()
    missionActive = true
    carryingBox = false
    onFoot = false
    boxProp = nil
    vehiclePos = nil
	notificationShown = false 
    if missionBlip then
        RemoveBlip(missionBlip)
        missionBlip = nil
    end

    local randomIndex = math.random(1, #FactionConfig.Delivery.Points)
    local missionPoint = FactionConfig.Delivery.Points[randomIndex]
    currentMission = missionPoint

    missionBlip = AddBlipForCoord(missionPoint.Item1.x, missionPoint.Item1.y, missionPoint.Item1.z)
    SetBlipSprite(missionBlip, 1)  
    SetBlipColour(missionBlip, 3)  
    SetBlipRoute(missionBlip, true)
	BeginTextCommandSetBlipName("STRING") 
    AddTextComponentString("Point de livraison") 
    EndTextCommandSetBlipName(missionBlip)

    -- TriggerEvent('ndz_notification', "~g~Nouvelle mission de livraison attribuée ! Rendez-vous au point de livraison.")
    ESX.ShowNotification("~g~Nouvelle mission de livraison attribuée ! Rendez-vous au point de livraison.")
end

--  ##########################################################################
--  ##########################################################################
--  ############ Fonction pour stopper une mission de livraison ##############
--  ##########################################################################
--  ##########################################################################

function StopDeliveryMission()
    if missionActive then
        if missionBlip then
            RemoveBlip(missionBlip)
            missionBlip = nil
        end

        if boxProp then
            DeleteObject(boxProp)
            boxProp = nil
        end

        missionActive = false
        carryingBox = false
        onFoot = false
        vehiclePos = nil

        ESX.ShowNotification("~r~Mission annulée.")

        if markerCreated then
            markerCreated = false
        end
    -- else
        -- ESX.ShowNotification("~r~Aucune mission en cours.")
    end
end

--  ##########################################################################
--  ##########################################################################
--  ######### Fonction de création du marker arrière de la voiture ###########
--  ##########################################################################
--  ##########################################################################

function CreateMarker(pos)
    Citizen.CreateThread(function()
        while onFoot and not carryingBox do  -- Vérifie si le joueur est à pied et n'a pas encore récupéré la caisse
            Citizen.Wait(0)
            DrawMarker(21, pos.x, pos.y, pos.z, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0, 255, 0, 0, 100, true, false, 2, nil, nil, false)
        end
    end)
end

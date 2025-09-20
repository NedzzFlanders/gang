-- Client
ESX = exports["es_extended"]:getSharedObject()

local isWorking, currentAction = false, nil

CreateThread(function()
    while true do
        local sleep = 1000
        if playerFaction and Config.FactionZones[playerFaction] then
            local ped = PlayerPedId()
            local coords = GetEntityCoords(ped)
            local FactionData = Config.FactionZones[playerFaction]
			local inZone = false -- pour savoir si on est dans une zone
			
for k, v in pairs(FactionData) do
    if v.coords then
        local dist = #(coords - v.coords)
        if dist < 15.0 then
            sleep = 0
            if not (currentAction == k and isWorking ) then
                DrawFactionMarker(v)
                if dist < 2.0 then
                    
                    -- 🔹 Message différent selon la zone
                    if k == "recolte" then
                        ESX.ShowHelpNotification("Appuyez sur ~INPUT_CONTEXT~ pour récolter")
                    elseif k == "traitement" then
                        ESX.ShowHelpNotification("Appuyez sur ~INPUT_CONTEXT~ pour traiter")
                    elseif k == "vente" then
                        ESX.ShowHelpNotification("Appuyez sur ~INPUT_CONTEXT~ pour vendre")
                    end

                    if IsControlJustPressed(0, 38) and (k == "recolte" or k == "traitement" or k == "vente") then
                        ToggleFactionAction(k)
                    end
                elseif currentAction == k and dist > 2.0 then
                    StopFactionAction()
                end
            end
            inZone = true
        end
    end
end

            if not inZone and currentAction then
                StopFactionAction()
            end
        end
        Wait(sleep)
    end
end)

-- 🔹 Gestion des actions
local function StartFactionLoop()
    CreateThread(function()
        while isWorking do
            if playerFaction and currentAction then
                TriggerServerEvent("Faction:doAction", playerFaction, currentAction)
            end
            Wait(3000)
        end
    end)
end

function ToggleFactionAction(action)
    if isWorking then
        StopFactionAction()
    else
        currentAction, isWorking = action, true
        StartFactionLoop()
    end
end

function StopFactionAction()
    isWorking, currentAction = false, nil
end

RegisterNetEvent("Faction:stopAction", StopFactionAction)

ESX = exports["es_extended"]:getSharedObject()

CreateThread(function()
    while true do
        local sleep = 1000

        if playerFaction and Config.FactionZones[playerFaction] then
            local ped = PlayerPedId()
            local coords = GetEntityCoords(ped)
            local FactionData = Config.FactionZones[playerFaction]

            local zones = {
                vault = {
                    label = "le coffre des " ..playerFaction,
                    action = function(data)
                        TriggerEvent('ox_inventory:openInventory', 'stash', data.export)
                    end
                },
                vaultPerso = {
                    label = "votre casier personnel",
                    action = function(data)
                        TriggerEvent('ox_inventory:openInventory', 'stash', data.export)
                    end
                },
                craft = {
                    label = "la table de crafting",
                    action = function(data)
                        exports.ox_inventory:openInventory('crafting', { id = data.export, index = 1 })
                    end
                }
            }

            for k, v in pairs(zones) do
                local zone = FactionData[k]
                if zone and zone.coords then
                    local distVault = #(coords - zone.coords)
                    if distVault < 3.0 then
                        sleep = 0
                        DrawFactionMarker(zone)
                        if distVault < 2.0 then
                            ESX.ShowHelpNotification(("Appuyez sur ~INPUT_CONTEXT~ pour ouvrir %s"):format(v.label))
                            if IsControlJustPressed(0, 38) then
                                v.action(zone)
                            end
                        end
                    end
                end
            end
        end

        Wait(sleep)
    end
end)

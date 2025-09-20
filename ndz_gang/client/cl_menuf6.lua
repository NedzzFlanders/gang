ESX = exports["es_extended"]:getSharedObject()
 
-- 🗺️ Menu F6 avec HeaderColor
function OpenFactionMenu()
	local color = Config.FactionZones[playerFaction] and Config.FactionZones[playerFaction].headerColor or {0, 0, 0}


    local FactionMenu = {
        Base = { 
            Title = "Menu " .. Config.FactionZones[playerFaction].Label, 
            Header = {"commonmenu", "interaction_bgd"},
            HeaderColor = color
        },
        Data = { currentMenu = "Actions disponibles" },
        Events = {
            onSelected = function(self, _, btn, PMenu, menuData)
			
			local player, distance = ESX.Game.GetClosestPlayer()  -- Récupérer le joueur le plus proche

            if player == -1 or distance > 3.0 then
				ESX.ShowNotification("Aucun joueur à proximité.")
                return 
            end
            if btn.name == "Carte d'identité" then
                InfoJoueur(player)  -- Appel de la fonction InfoJoueur avec l'ID du joueur
                CloseMenu()
            elseif btn.name == "Fouiller" then
                ExecuteCommand('openplayerinv ' .. GetPlayerServerId(player))
                CloseMenu()
            elseif btn.name == "Ligotter / Libérer" then				
                TriggerServerEvent('Faction:handcuff', GetPlayerServerId(player))  -- Envoi au serveur
            elseif btn.name == "Kidnapper" then
                TriggerServerEvent('Faction:drag', GetPlayerServerId(player))  -- Envoi au serveur
            elseif btn.name == "Cagouler" then
                   TriggerServerEvent('Faction::cagoule', GetPlayerServerId(player))
			elseif btn.name == "Jeter dans un véhicule" then
				local playerPed = PlayerPedId()
				local playerCoords = GetEntityCoords(playerPed)
				local vehicle = GetClosestVehicle(playerCoords.x, playerCoords.y, playerCoords.z, 5.0, 0, 71) -- 5.0 est la distance de recherche, ajustable
				if vehicle ~= 0 then
					TriggerServerEvent('Faction::putInVehicle', GetPlayerServerId(player))
					CloseMenu()
				else
					ESX.ShowNotification("Aucun véhicule à proximité")
				end
            elseif btn.name == "Sortir du véhicule" then
                TriggerServerEvent('Faction::OutVehicle', GetPlayerServerId(player))
                CloseMenu()
            end
            end,
        },
        Menu = {
            ["Actions disponibles"] = {
                b = {
                    { name = "Carte d'identité", ask = "→", askX = true },
                    { name = "Fouiller", ask = "→", askX = true },
                    { name = "Ligotter / Libérer", ask = "→", askX = true },
                    { name = "Kidnapper", ask = "→", askX = true },
                    { name = "Cagouler", ask = "→", askX = true },
                    { name = "Jeter dans un véhicule", ask = "→", askX = true },
                }
            },
        }
    }
    CreateMenu(FactionMenu)
end


function InfoJoueur(player)
	local color = Config.FactionZones[playerFaction] and Config.FactionZones[playerFaction].headerColor or {0, 0, 0}

    -- Récupérer les données du joueur
    ESX.TriggerServerCallback('Faction:getOtherPlayerData', function(data)

        -- Traitement des données pour le label de l'emploi
        if data.job and data.job.grade_label and data.job.grade_label ~= '' then
            jobLabel = 'Emploi : ' .. data.job.label .. ' - ' .. data.job.grade_label
        elseif data.job and data.job.label then
            jobLabel = 'Emploi : ' .. data.job.label
        else
            jobLabel = 'Emploi : Unknown'
        end

        -- Traitement des données pour le label de la faction
        if data.faction and data.faction.grade_label and data.faction.grade_label ~= '' then
            factionLabel = 'Gang : ' .. data.faction.label .. ' - ' .. data.faction.grade_label
        elseif data.faction and data.faction.label then
            factionLabel = 'Gang : ' .. data.faction.label
        else
            factionLabel = 'Gang : Unknown'
        end

        -- Assurez-vous que les données sex, dob et height ne sont pas "Unknown"
        local sexLabel = 'Sexe : ' .. (data.sex or 'Unknown')
        local dobLabel = 'Anniversaire : ' .. (data.dob or 'Unknown')
        local heightLabel = 'Taille : ' .. (data.height or 'Unknown')
        local idLabel = 'Nom & Prénom : ' .. (data.name or 'Unknown')
		
        -- Créer la liste des éléments pour le menu
        local elements = {
            { name = idLabel, value = nil },
            { name = sexLabel, value = nil },
            { name = dobLabel, value = nil },
            { name = heightLabel, value = nil },
            { name = jobLabel, value = nil },
            { name = factionLabel, value = nil },
        }

        -- Ouvrir le menu personnalisé avec les données du joueur
        CreateMenu({
            Base = { 
                Header = {"commonmenu", "interaction_bgd"}, 
                Title = "Carte d'identité", 
                HeaderColor = color
            },
            Data = { currentMenu = "Carte d'identité" },
            Menu = {
                ["Carte d'identité"] = {
                    b = elements
                }
            },
            Events = {
                onSelected = function(self, menuData, currentButton)
                    -- Si un bouton est sélectionné, aucune action particulière (dans ce cas)
                    -- puisque c'est uniquement pour afficher les infos du joueur
                end
            }
        })
    end, GetPlayerServerId(player))
end


-- 🎹 Ouvrir le menu avec F6
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1)
        if IsControlJustPressed(0, 168) then -- F6
            if playerFaction and Config.FactionZones[playerFaction] then
                OpenFactionMenu()
            end
        end
    end
end)


-- Handcuff

RegisterNetEvent('Faction:handcuff')
AddEventHandler('Faction:handcuff', function()

  IsHandcuffed    = not IsHandcuffed;
  local playerPed = GetPlayerPed(-1)

  Citizen.CreateThread(function()

    if IsHandcuffed then

      RequestAnimDict('mp_arresting')

      while not HasAnimDictLoaded('mp_arresting') do
        Wait(100)
      end

      TaskPlayAnim(playerPed, 'mp_arresting', 'idle', 8.0, -8, -1, 49, 0, 0, 0, 0)
      SetEnableHandcuffs(playerPed, true)
      SetPedCanPlayGestureAnims(playerPed, false)
      FreezeEntityPosition(playerPed,  true)

    else

      ClearPedSecondaryTask(playerPed)
      SetEnableHandcuffs(playerPed, false)
      SetPedCanPlayGestureAnims(playerPed,  true)
      FreezeEntityPosition(playerPed, false)

    end

  end)
end)


Citizen.CreateThread(function()
  while true do
    Wait(0)
    if IsHandcuffed then
      DisableControlAction(0, 142, true) -- MeleeAttackAlternate
      DisableControlAction(0, 30,  true) -- MoveLeftRight
      DisableControlAction(0, 31,  true) -- MoveUpDown
    end
  end
end)

-- Kidnapper

RegisterNetEvent('Faction::drag')
AddEventHandler('Faction::drag', function(cop)
  TriggerServerEvent('esx:clientLog', 'starting dragging')
  IsDragged = not IsDragged
  CopPed = tonumber(cop)
end)

Citizen.CreateThread(function()
  while true do
    Wait(0)
    if IsHandcuffed then
      if IsDragged then
        local ped = GetPlayerPed(GetPlayerFromServerId(CopPed))
        local myped = GetPlayerPed(-1)
        AttachEntityToEntity(myped, ped, 11816, 0.54, 0.54, 0.0, 0.0, 0.0, 0.0, false, false, false, false, 2, true)
      else
        DetachEntity(GetPlayerPed(-1), true, false)
      end
    end
  end
end)

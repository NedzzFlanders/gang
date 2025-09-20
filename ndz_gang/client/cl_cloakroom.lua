ESX = exports["es_extended"]:getSharedObject()

function SetUniform(uniform)
    local playerPed = PlayerPedId()
    local sex = GetEntityModel(playerPed) == GetHashKey('mp_m_freemode_01') and 'male' or 'female'
    
    if Config.FactionZones[playerFaction] 
    and Config.FactionZones[playerFaction].cloackroom 
    and Config.FactionZones[playerFaction].cloackroom.uniforms[uniform] 
    and Config.FactionZones[playerFaction].cloackroom.uniforms[uniform][sex] then

        local uniformData = Config.FactionZones[playerFaction].cloackroom.uniforms[uniform][sex]

        -- ⚠️ correction : arms = composant séparé, pas pants
        SetPedComponentVariation(playerPed, 3, uniformData.arms, 0, 0) 
        SetPedComponentVariation(playerPed, 8, uniformData.tshirt_1, uniformData.tshirt_2, 0) 
        SetPedComponentVariation(playerPed, 11, uniformData.torso_1, uniformData.torso_2, 0)  
        SetPedComponentVariation(playerPed, 4, uniformData.pants_1, uniformData.pants_2, 0)   
        SetPedComponentVariation(playerPed, 6, uniformData.shoes_1, uniformData.shoes_2, 0)   

        if uniformData.helmet_1 then
            SetPedPropIndex(playerPed, 0, uniformData.helmet_1, uniformData.helmet_2, true)
        end

        if uniformData.glasses_1 then
            SetPedPropIndex(playerPed, 1, uniformData.glasses_1, uniformData.glasses_2, true)
        end
    else
        ESX.ShowNotification("~r~Tenue introuvable.")
    end
end

--  ##########################################################################
--  ##########################################################################
--  #########  Fonction pour revenir à la tenue de base (citoyen) ############
--  ##########################################################################
--  ##########################################################################

function RevertToCitizenWear()
    ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin, factionSkin)
        TriggerEvent('skinchanger:loadSkin', skin)
        TriggerEvent('esx:restoreLoadout')
    end)
end



function OpenCloackroomMenu()
    local FactionData = Config.FactionZones[playerFaction]
    if not FactionData or not FactionData.cloackroom then
        ESX.ShowNotification("~r~Vestiaire indisponible pour ce métier.")
        return
    end

    local color = FactionData.headerColor or {0, 0, 0}
    local uniforms = FactionData.cloackroom.uniforms

    local buttons = {
        { name = "Tenue Citoyen", ask = "→", askX = true }
    }

    -- génère le menu automatiquement selon les uniforms du config
	for uniformName, data in pairs(uniforms) do
		-- Vérifie le grade requis
		if not data.grade or data.grade == PlayerData.faction.grade_name then
			table.insert(buttons, { name = uniformName, ask = "→", askX = true })
		end
	end


    local CloackroomMenu = {
        Base = { 
            Title = "Vestiaire - " .. FactionData.Label, 
            Header = {"commonmenu", "interaction_bgd"},
            HeaderColor = color
        },
        Data = { currentMenu = "Vestiaire" },
        Events = {
            onSelected = function(self, _, btn, PMenu, menuData)
                if btn.name == "Tenue Citoyen" then
                    RevertToCitizenWear() 
					CloseMenu(true)
                elseif uniforms[btn.name] then
                    SetUniform(btn.name)
					CloseMenu(true)
                end
            end,
        },
        Menu = {
            ["Vestiaire"] = {
                b = buttons
            }
        }
    }
    CreateMenu(CloackroomMenu)
end

--  ##########################################################################
--  ##########################################################################
--  ########  Affiche le marqueur et vérifie la proximité du joueur ##########
--  ##########################################################################
--  ##########################################################################

Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        if playerFaction and Config.FactionZones[playerFaction] then
            local FactionData = Config.FactionZones[playerFaction]
            local coords = GetEntityCoords(PlayerPedId())

            -- 🔹 Marker Garage
            if FactionData.cloackroom then
                local distCloak  = #(coords - FactionData.cloackroom.coords)
                if distCloak  < 15.0 then
                    sleep = 0
                    DrawFactionMarker(FactionData.cloackroom)
                    if distCloak  < 2.0 then
                        ESX.ShowHelpNotification("Appuyez sur ~INPUT_CONTEXT~ pour ouvrir le Vestiaire")
                        if IsControlJustPressed(0, 38) then
                            OpenCloackroomMenu()
                        end
                    end
                end
            end
        end
        Citizen.Wait(sleep)
    end
end)

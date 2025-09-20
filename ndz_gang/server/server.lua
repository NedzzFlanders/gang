ESX = exports["es_extended"]:getSharedObject()

local function sendToDiscord(faction, message)
    local factionConfig = Config.FactionZones[faction]
    if not factionConfig or not factionConfig.Webhook then
        print(("⚠️ Webhook non configuré pour faction : %s"):format(faction))
        return
    end

    local webhook = factionConfig.Webhook
    local embed = {
        {
            ["color"] = webhook.Color or 16777215,
            ["title"] = webhook.NameGang or faction,
            ["description"] = message,
            ["footer"] = {
            ["text"] = "DreamCity le " .. os.date("%d/%m/%Y %H:%M:%S"), -- Ajoute la date et l'heure
            }
        }
    }

    PerformHttpRequest(webhook.webhookURL, function(err, text, headers)
        if err ~= 204 then
            print(("[WEBHOOK] Erreur pour %s (%s): %s"):format(faction, err, text))
        end
    end, 'POST', json.encode({embeds = embed}), {['Content-Type'] = 'application/json'})
end





-- Menu Identité 
ESX.RegisterServerCallback('Faction:getOtherPlayerData', function(source, cb, target)
    local xPlayer = ESX.GetPlayerFromId(target)
    local identifier = GetPlayerIdentifiers(target)[1]

    -- Retirer le préfixe "license:" si nécessaire
    local cleanedIdentifier = identifier:gsub('license:', '')

    print("Identifiant nettoyé récupéré du joueur:", cleanedIdentifier)

    local result = MySQL.Sync.fetchAll("SELECT * FROM users WHERE identifier = @identifier", {
        ['@identifier'] = cleanedIdentifier
    })

    if result and result[1] then
        local user = result[1]

        -- Log les données récupérées
        print("Données récupérées du joueur:", json.encode(user))

        local sex = user['sex'] and user['sex']:upper() == 'M' and 'Homme' or user['sex']:upper() == 'F' and 'Femme' or 'Inconnu'
        local dob = user['dateofbirth'] or 'Inconnu'
        local height = user['height'] and user['height'] .. " Cm" or 'Inconnu'

        -- Récupérer le nom et prénom RP du joueur à partir de la base de données
        local fullName = (user['firstname'] or 'Inconnu') .. ' ' .. (user['lastname'] or 'Inconnu')

        local data = {
            name = fullName,   -- Utilisation du nom et prénom RP ici
            job = xPlayer.job,
            faction = xPlayer.faction,
            inventory = xPlayer.inventory,
            accounts = xPlayer.accounts,
            weapons = xPlayer.loadout,
            sex = sex,
            dob = dob,
            height = height
        }

        cb(data)
    else
        -- Log si aucun utilisateur n'est trouvé
        print("Aucun utilisateur trouvé pour l'identifiant nettoyé:", cleanedIdentifier)
        cb({
            name = 'Inconnu',  -- Nom inconnu si aucune donnée n'est trouvée
            job = xPlayer.job,
            faction = xPlayer.faction,
            inventory = xPlayer.inventory,
            accounts = xPlayer.accounts,
            weapons = xPlayer.loadout,
            sex = 'Inconnu',
            dob = 'Inconnu',
            height = 'Inconnu'
        })
    end
end)

RegisterServerEvent('Faction:handcuff')
AddEventHandler('Faction:handcuff', function(target)
  TriggerClientEvent('Faction:handcuff', target)
end)

RegisterServerEvent('Faction:drag')
AddEventHandler('Faction:drag', function(target)
  local _source = source
  TriggerClientEvent('Faction:drag', target, _source)
end)

RegisterServerEvent('Faction:putInVehicle')
AddEventHandler('Faction:putInVehicle', function(target)
  TriggerClientEvent('Faction:putInVehicle', target)
end)

RegisterServerEvent('Faction:OutVehicle')
AddEventHandler('Faction:OutVehicle', function(target)
    TriggerClientEvent('Faction:OutVehicle', target)
end)


ESX.RegisterServerCallback('Faction:getSocietyMoney', function(source, cb, societyName)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then 
        print("^1[Factions] ERREUR : joueur introuvable^0")
        cb(0)
        return
    end

    -- Vérifie que le joueur est le boss de la Faction
    if xPlayer.faction and xPlayer.faction.name and xPlayer.faction.grade_name then
        if xPlayer.faction.grade_name == 'boss' then
            TriggerEvent('esx_addonaccount:getSharedAccount', societyName, function(account)
                if account then
                    print(("[Factions] %s (%s) consulte l'argent de la société %s : %d$"):format(
                        xPlayer.getName(), xPlayer.identifier, societyName, account.money))
                    cb(account.money)
                else
                    print(("[Factions] ⚠️ Compte société introuvable : %s"):format(societyName))
                    cb(0)
                end
            end)
        else
            print(("[Factions] ⚠️ %s (%s) n'est pas boss, accès refusé à %s"):format(
                xPlayer.getName(), xPlayer.identifier, societyName))
            cb(0)
        end
    else
        print(("[Factions] ⚠️ %s (%s) : faction ou grade non défini"):format(
            xPlayer.getName(), xPlayer.identifier))
        cb(0)
    end
end)


RegisterServerEvent('Faction:addMoney')
AddEventHandler('Faction:addMoney', function(societyName, amount)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer.faction and xPlayer.faction.name and xPlayer.faction.grade_name then
        if amount > 0 then
            if xPlayer.getMoney() >= amount then
                xPlayer.removeMoney(amount)
                TriggerEvent('esx_addonaccount:getSharedAccount', societyName, function(account)
                    if account then
                        account.addMoney(amount)
                        TriggerClientEvent('esx:showNotification', source,  "Vous avez ajouté ~g~" .. amount .. " $ ~s~à la société.")

                        -- 📢 ENVOI WEBHOOK
							sendToDiscord(
								xPlayer.faction.name,
								string.format("🟢 **%s** a ajouté **%d $** au compte des **%s**",
									xPlayer.getName(),
									amount,
									Config.FactionZones[xPlayer.faction.name].Webhook.NameGang or xPlayer.faction.name
								)
							)
                    else
                        TriggerClientEvent('esx:showNotification', source,  "Erreur: le compte de la société est introuvable.")
                    end
                end)
            else
                TriggerClientEvent('esx:showNotification', source,  "Fonds insuffisants dans votre compte personnel")
            end
        else
            TriggerClientEvent('esx:showNotification', source,  "Montant invalide.")
        end
    else
        TriggerClientEvent('esx:showNotification', source,  "Vous n'êtes pas autorisé à ajouter de l'argent à la société.")
    end
end)



RegisterServerEvent('Faction:removeMoney')
AddEventHandler('Faction:removeMoney', function(societyName, amount)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer.faction and xPlayer.faction.name and xPlayer.faction.grade_name then
        if amount > 0 then
            TriggerEvent('esx_addonaccount:getSharedAccount', societyName, function(account)
                if account.money >= amount then
                    account.removeMoney(amount)
                    xPlayer.addMoney(amount)
                    TriggerClientEvent('esx:showNotification', source,  "Vous avez retiré ~r~" .. amount .. " $ ~s~de la société.")
					
                        -- 📢 ENVOI WEBHOOK
							sendToDiscord(
                        xPlayer.faction.name,
                        string.format("🔴 **%s** a retiré **%d $** du compte des **%s**",
                            xPlayer.getName(),
                            amount,
                            Config.FactionZones[xPlayer.faction.name].Webhook.NameGang or xPlayer.faction.name
                        )
                    )
                else
                    TriggerClientEvent('esx:showNotification', source, "Fonds insuffisants dans la société.")
                end
            end)
        else
             TriggerClientEvent('esx:showNotification', source, "Montant invalide.")
        end
    else
         TriggerClientEvent('esx:showNotification', source, "Vous n'êtes pas autorisé à retirer de l'argent de la société.")
    end
end)



ESX.RegisterServerCallback('Faction:getEmployees', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer.faction and xPlayer.faction.name and xPlayer.faction.grade_name then
	
        local factionName = xPlayer.faction.name 

        MySQL.Async.fetchAll([[
            SELECT u.firstname, u.lastname, u.identifier, u.faction, u.faction_grade, jg.label as grade_label
            FROM users u
            LEFT JOIN faction_grades jg ON jg.faction_name = u.faction AND jg.grade = u.faction_grade
            WHERE u.faction = @factionName
        ]], {
            ['@factionName'] = factionName
        }, function(result)
            local employees = {}
            if #result > 0 then
                for i = 1, #result, 1 do
                    table.insert(employees, {
                        name = result[i].firstname .. " " .. result[i].lastname,
                        faction = result[i].faction,
                        grade = result[i].faction_grade,
                        grade_label = result[i].grade_label,
                        identifier = result[i].identifier
                    })
                end
                cb(employees)
            else
                cb({})
            end
        end)
    else
        cb({})
    end
end)

 
function updatePlayerFaction(identifier, factionName, factionGrade, callback)
    local query = 'UPDATE users SET faction = ?, faction_grade = ? WHERE identifier = ?'

    MySQL.Async.execute(query, {factionName, factionGrade, identifier}, function(result)
        if result > 0 then
            callback(true)
        else
            print("Update failed or no rows affected:", json.encode(result))
            callback(false)
        end
    end)
end

ESX.RegisterServerCallback('Faction:getPlayerStatusAndFullName', function(source, cb, playerServerId, factionName)
    local xPlayer = ESX.GetPlayerFromId(playerServerId)

    if not xPlayer then
        print(("[Faction] ⚠️ Impossible de récupérer le joueur avec l'ID serveur %s"):format(playerServerId))
        cb(false, "", "")
        return
    end

    local faction = xPlayer.getFaction()
    local isInFaction = faction and faction.name == factionName -- factionName passé depuis le client

    MySQL.Async.fetchAll(
        'SELECT firstname, lastname FROM users WHERE identifier = @identifier',
        { ['@identifier'] = xPlayer.identifier },
        function(result)
            local firstname, lastname = "", ""
            if result[1] then
                firstname = result[1].firstname or ""
                lastname = result[1].lastname or ""
            end
            cb(isInFaction, firstname, lastname)
            print(("[Faction] Joueur %s (%s) - Faction correct: %s, Nom complet: %s %s")
                :format(GetPlayerName(playerServerId), xPlayer.identifier, tostring(isInFaction), firstname, lastname))
        end
    )
end)



-- 🟢 **Recruter un employé**
RegisterNetEvent('Faction:recruitEmployee')
AddEventHandler('Faction:recruitEmployee', function(playerServerId)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    local targetPlayer = ESX.GetPlayerFromId(playerServerId)

    if not targetPlayer then
        TriggerClientEvent('esx:showNotification', _source, 'Le joueur n\'est pas en ville.')
        return
    end

    local factionName = xPlayer.faction.name -- faction du boss
    local factionLabel = xPlayer.faction.label -- faction du boss
    targetPlayer.setFaction(factionName, 0)
    TriggerClientEvent('esx:showNotification', _source, 'Vous avez recruté ' .. targetPlayer.getName())
	                        -- 📢 ENVOI WEBHOOK
							sendToDiscord(
								xPlayer.faction.name,
								string.format("🟢 **%s** a recruté **%d $** au sein des **%s**",
									xPlayer.getName(),
									targetPlayer.getName,
									Config.FactionZones[xPlayer.faction.name].Webhook.NameGang or xPlayer.faction.name
								)
							)
    TriggerClientEvent('esx:showNotification', targetPlayer.source, 'Vous avez été recruté dans l\'entreprise : \n' .. factionLabel)
end)



-- 🟢 **Virer un employé**
RegisterNetEvent('Faction:fireEmployee')
AddEventHandler('Faction:fireEmployee', function(employeeIdentifier)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    local targetPlayer = ESX.GetPlayerFromIdentifier(employeeIdentifier)

    if not targetPlayer then 
        TriggerClientEvent('esx:showNotification', _source, 'La personne n\'est pas en ville.')
        return 
    end

    updatePlayerFaction(targetPlayer.identifier, 'nofaction', 0, function(success)
        if success then
		    local factionName = xPlayer.faction.name -- faction du boss
			local factionLabel = xPlayer.faction.label -- faction du boss
            targetPlayer.setFaction('nofaction', 0)
            TriggerClientEvent('esx:showNotification', _source, 'Vous avez viré ' .. targetPlayer.getName() .. ' de l\'entreprise.')
	                        -- 📢 ENVOI WEBHOOK
							sendToDiscord(
								xPlayer.faction.name,
								string.format("🟢 **%s** a viré **%d $** des **%s**",
									xPlayer.getName(),
									targetPlayer.getName,
									Config.FactionZones[xPlayer.faction.name].Webhook.NameGang or xPlayer.faction.name
								)
							)
            TriggerClientEvent('esx:showNotification', targetPlayer.source, 'Vous avez été viré de l\'entreprise : \n' .. factionLabel)
            TriggerClientEvent('Faction:updateEmployeeList', _source)
        else
            TriggerClientEvent('esx:showNotification', _source, 'Erreur lors de la mise à jour du poste de l\'employé.')
        end
    end)
end)

-- 🟡 **Promouvoir un employé**
RegisterNetEvent('Faction:promoteEmployee')
AddEventHandler('Faction:promoteEmployee', function(employeeIdentifier)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    local targetPlayer = ESX.GetPlayerFromIdentifier(employeeIdentifier)

    if not targetPlayer then 
        TriggerClientEvent('esx:showNotification', _source, 'La personne n\'est pas en ville.')
        return 
    end

    local factionName = xPlayer.faction.name

    if targetPlayer.getFaction().name == factionName then
        local currentFaction = targetPlayer.getFaction()
        updatePlayerFaction(targetPlayer.identifier, factionName, currentFaction.grade + 1, function(success)
            if success then
				local factionName = xPlayer.faction.name -- faction du boss
				local factionLabel = xPlayer.faction.label -- faction du boss
                targetPlayer.setFaction(factionName, currentFaction.grade + 1)
                TriggerClientEvent('esx:showNotification', _source, 'Vous avez promu ' .. targetPlayer.getName() .. '.')
					                        -- 📢 ENVOI WEBHOOK
							sendToDiscord(
								xPlayer.faction.name,
								string.format("🟢 **%s** a promu **%d $** au sein des **%s**",
									xPlayer.getName(),
									targetPlayer.getName,
									Config.FactionZones[xPlayer.faction.name].Webhook.NameGang or xPlayer.faction.name
								)
							)
                TriggerClientEvent('esx:showNotification', targetPlayer.source, 'Vous avez été promu dans l\'entreprise : \n' .. factionLabel)
                TriggerClientEvent('Faction:updateEmployeeList', _source)
            else
                TriggerClientEvent('esx:showNotification', _source, 'Erreur lors de la promotion de cet employé.')
            end
        end)
    else
        TriggerClientEvent('esx:showNotification', _source, 'Impossible de promouvoir ce joueur. Il n\'appartient pas à votre entreprise.')
    end
end)

-- 🔴 **Rétrograder un employé**
RegisterNetEvent('Faction:demoteEmployee')
AddEventHandler('Faction:demoteEmployee', function(employeeIdentifier)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    local targetPlayer = ESX.GetPlayerFromIdentifier(employeeIdentifier)

    if not targetPlayer then 
        TriggerClientEvent('esx:showNotification', _source, 'La personne n\'est pas en ville.')
        return 
    end

    local factionName = xPlayer.faction.name

    if targetPlayer.getFaction().name == factionName then
        local currentFaction = targetPlayer.getFaction()
        if currentFaction.grade > 0 then
            updatePlayerFaction(targetPlayer.identifier, factionName, currentFaction.grade - 1, function(success)
                if success then
					local factionName = xPlayer.faction.name -- faction du boss
					local factionLabel = xPlayer.faction.label -- faction du boss
                    targetPlayer.setFaction(factionName, currentFaction.grade - 1)
                    TriggerClientEvent('esx:showNotification', _source, 'Vous avez rétrogradé ' .. targetPlayer.getName() .. '.')
										                        -- 📢 ENVOI WEBHOOK
							sendToDiscord(
								xPlayer.faction.name,
								string.format("🟢 **%s** a rétrogradé **%d $** au sein des **%s**",
									xPlayer.getName(),
									targetPlayer.getName,
									Config.FactionZones[xPlayer.faction.name].Webhook.NameGang or xPlayer.faction.name
								)
							)
                    TriggerClientEvent('esx:showNotification', targetPlayer.source, 'Vous avez été rétrogradé dans l\'entreprise : \n' .. factionLabel)
                    TriggerClientEvent('Faction:updateEmployeeList', _source)
                else
                    TriggerClientEvent('esx:showNotification', _source, 'Erreur lors de la rétrogradation de cet employé.')
                end
            end)
        else
            TriggerClientEvent('esx:showNotification', _source, 'Impossible de rétrograder ce joueur. Il est déjà au grade le plus bas.')
        end
    else
        TriggerClientEvent('esx:showNotification', _source, 'Impossible de rétrograder ce joueur. Il n\'appartient pas à votre entreprise.')
    end
end)



-- Coffre perso et organisation

AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end

    local factions = {
        { name = "ballas",   label = "Ballas" },
        { name = "vagos",    label = "Vagos" },
        { name = "madrazo",  label = "Madrazo" },
        { name = "famillies",label = "Famillies" },
        { name = "marabunta",label = "Marabunta" },
    }

    for _, f in ipairs(factions) do
        -- Casier personnel
        exports.ox_inventory:RegisterStash(
            f.name .. "lcokerperso",          -- identifiant unique
            "Casier Personnel " .. f.label,   -- label
            70,                               -- slots
            70000,                            -- poids
            true,                             -- owner (stash unique par joueur)
            { [f.name] = 0 }                  -- groupes autorisés
        )

        -- Coffre entreprise
        exports.ox_inventory:RegisterStash(
            f.name .. "lcoker",
            "Coffre " .. f.label,
            70,
            70000,
            false,                            -- coffre partagé
            { [f.name] = 0 }
        )
    end

    print("^2[FactionVault] Tous les stashes factions ont été enregistrés avec succès !^0")
end)





--  ##########################################################################
--  ##########################################################################
--  #############   Fonction pour supprimer le véhicule actuel ###############
--  ##########################################################################
--  ##########################################################################


RegisterNetEvent('FactionCar:VehicleOut')
AddEventHandler('FactionCar:VehicleOut', function(vehicleName, vehicleLabel, faction)
    local xPlayer = ESX.GetPlayerFromId(source)
    local identifier = xPlayer.identifier

    local companyLabel = (Config.FactionZones[faction] and Config.FactionZones[faction].Label) or "Inconnu"

    MySQL.Async.execute(
        'INSERT INTO open_car (label, value, NB, got, name, identifier) VALUES (@label, @value, @NB, @got, @name, @identifier)',
        {
            ['@label']       = 'Clés',
            ['@value']       = vehicleName,  
            ['@NB']          = 2,
            ['@got']         = 'true',
            ['@name']        = vehicleLabel .. " " .. companyLabel,  -- Véhicule + entreprise
            ['@identifier']  = identifier
        },
        function(result)
            TriggerClientEvent('esx:showNotification', xPlayer.source, "Vous avez sorti un(e) :\n~b~".. vehicleLabel .."\n~s~Plaque : ~b~" .. vehicleName)
										sendToDiscord(
								xPlayer.faction.name,
								string.format("🟢 **%s** a sorti un(e) **%s** du garage des **%s**",
									xPlayer.getName(),
									vehicleLabel,
									Config.FactionZones[xPlayer.faction.name].Webhook.NameGang or xPlayer.faction.name
								)
							)
            print('Clés ajoutées pour le joueur ' .. identifier .. ' : ' .. vehicleLabel .. ' ('..companyLabel..') véhicule sorti.')
        end
    )
end)




-- Événement déclenché lorsque le joueur rentre un véhicule dans le garage

RegisterNetEvent('FactionCar:VehicleIn')
AddEventHandler('FactionCar:VehicleIn', function(plate)
    local xPlayer = ESX.GetPlayerFromId(source)
    local identifier = xPlayer.identifier

    MySQL.Async.execute(
        'DELETE FROM open_car WHERE value = @value AND identifier = @identifier AND NB = @NB',
        {
            ['@value'] = plate,
            ['@identifier'] = identifier,
            ['@NB'] = 2
        },
        function(result)
												sendToDiscord(
								xPlayer.faction.name,
								string.format("🔴 **%s** a rangé un(e) **%s** dans le garage des **%s**",
									xPlayer.getName(),
									vehicleLabel,
									Config.FactionZones[xPlayer.faction.name].Webhook.NameGang or xPlayer.faction.name
								)
							)
            print('Clés supprimées pour le joueur ' .. identifier .. ' véhicule rangé avec la plaque : ' .. plate)
        end
    )
end)
 

-- Recolte / Trait / Vente
RegisterServerEvent("Faction:doAction")
AddEventHandler("Faction:doAction", function(faction, action)
    local xPlayer = ESX.GetPlayerFromId(source)
    local FactionData = Config.FactionZones[faction]

    if not FactionData or not FactionData[action] then return end

    local item = FactionData[action].item

    if item then
        if xPlayer.canCarryItem(item, 1) then
            xPlayer.addInventoryItem(item, 1)
        else
            xPlayer.showNotification("~r~Inventaire plein !")
            TriggerClientEvent("Faction:stopAction", source)
        end
    -- else
        -- Pas d'item défini → c'est peut-être juste un garage ou autre action spéciale
        -- print(("Faction: Action %s pour %s ne nécessite pas d'item."):format(action, faction))
    end
end)


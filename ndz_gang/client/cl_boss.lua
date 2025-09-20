ESX = exports["es_extended"]:getSharedObject()

--  ##########################################################################
--  ##########################################################################
--  #####################  Fonction pour ouvrir le menu  #####################
--  ##########################################################################
--  ##########################################################################

function OpenBossActionsMenu()
    local FactionData = Config.FactionZones[playerFaction]
    local color = FactionData and FactionData.headerColor or {0, 0, 0}

    local menuItems = {}
	ESX.TriggerServerCallback('Faction:getSocietyMoney', function(societyMoney)
        table.insert(menuItems, { 
            name = "Argent société : " .. societyMoney .." ~g~$", 
            action = "noAction"  
        })

        table.insert(menuItems, { 
            name = "Ajouter de l'argent", 
            action = "addMoney" 
        })
        table.insert(menuItems, { 
            name = "Retirer de l'argent", 
            action = "removeMoney" 
        })
        table.insert(menuItems, { 
            name = "Recruter un employé", 
            action = "recruitEmployees" 
        })
        table.insert(menuItems, { 
            name = "Liste des employés", 
            action = "manageEmployees" 
        })

        CreateMenu({
            Base = { Header = {"commonmenu", "interaction_bgd"}, Title = "Menu Patron", HeaderColor = color },
            Data = { currentMenu = "Menu Patron" },
            Menu = { ["Menu Patron"] = { b = menuItems } },
            Events = {
                onSelected = function(self, menuData, currentButton)
                    local action = currentButton.action
                    if action == "addMoney" then
                        OpenMoneyDialog("add")
                    elseif action == "removeMoney" then
                        OpenMoneyDialog("remove")
                    elseif action == "recruitEmployees" then
                        OpenRecruitMenu()
                    elseif action == "manageEmployees" then
                        OpenManagementMenu()
                    end

                    if action ~= "noAction" then
                        CloseMenu() 
                    end
                end
            }
        })
	end, FactionData.societyName)
end

--  ##########################################################################
--  ##########################################################################
--  ##############  Fonction pour ouvrir le dialogue de montant  #############
--  ##########################################################################
--  ##########################################################################

function OpenMoneyDialog(action)
    local color = FactionData and FactionData.headerColor or {0, 0, 0}
    local FactionData = Config.FactionZones[playerFaction]
    if not FactionData then return end

    local societyName = FactionData.societyName
    local dialogTitle = action == "add" and "Ajouter de l'argent" or "Retirer de l'argent"

    AskEntry(function(result)
        local amount = tonumber(result)

        if amount and amount > 0 then
            if action == "add" then
                TriggerServerEvent('Faction:addMoney', societyName, amount)
            elseif action == "remove" then
                TriggerServerEvent('Faction:removeMoney', societyName, amount)
            end
            CloseMenu()
        else
            ESX.ShowNotification("~r~Montant invalide.")
        end
    end, "Montant à " .. (action == "add" and "ajouter" or "retirer") .. " :", 10)
end


--  ##########################################################################
--  ##########################################################################
--  ###########  Fonction pour ouvrir le menu de Liste des employés  #########
--  ##########################################################################
--  ##########################################################################

function OpenManagementMenu()
    local FactionData = Config.FactionZones[playerFaction]
    local color = FactionData and FactionData.headerColor or {0, 0, 0}
    local menuItems = {}
	
    ESX.TriggerServerCallback('Faction:getEmployees', function(employees)
   
        if employees and #employees > 0 then
            for i = 1, #employees, 1 do
                local gradeLabel = employees[i].grade_label or "Grade inconnu" 
                table.insert(menuItems, { 
                    name = employees[i].name .. " - " .. gradeLabel, 
                    action = "manageEmployee_" .. employees[i].identifier 
                })
            end
        else
            table.insert(menuItems, { 
                name = "Aucun employé trouvé.", 
                action = "noAction" 
            })
        end

        CreateMenu({
            Base = { Header = {"commonmenu", "interaction_bgd"}, Title = "Liste des employés", HeaderColor = color },
            Data = { currentMenu = "Liste des employés" },
            Menu = { ["Liste des employés"] = { b = menuItems } },
            Events = {
                onSelected = function(self, menuData, currentButton)
                    local action = currentButton.action
					local employeeIdentifier = string.match(action, "manageEmployee_(.*)")
					if employeeIdentifier then
						CloseMenu()
                        OpenEmployeeManagementMenu(employeeIdentifier) -- 🔥 Sous-menu pour l'employé
					else
						print("Aucun identifiant d'employé trouvé dans l'action.") 
					end
                end
            }
        })
    end)  
end

--  ##########################################################################
--  ##########################################################################
--  #######  Fonction pour ouvrir le menu pour recruter des employés  ########
--  ##########################################################################
--  ##########################################################################

function OpenRecruitMenu()
    local FactionData = Config.FactionZones[playerFaction]
    if not FactionData then return end
    local color = FactionData.headerColor or {0, 0, 0}
    local nearbyPlayers = ESX.Game.GetPlayersInArea(GetEntityCoords(PlayerPedId()), 10.0)
    local menuItems = {}

    if #nearbyPlayers > 0 then
        local remaining = #nearbyPlayers

        for i = 1, #nearbyPlayers do
            local playerServerId = GetPlayerServerId(nearbyPlayers[i])

            ESX.TriggerServerCallback('Faction:getPlayerStatusAndFullName', function(isInFaction, firstname, lastname)
                if not isInFaction then
                    table.insert(menuItems, {
                        name = firstname .. " " .. lastname,
                        value = playerServerId
                    })
                end

                remaining = remaining - 1
                if remaining == 0 then
                    if #menuItems == 0 then
                        table.insert(menuItems, { name = "Aucun citoyen trouvé.", action = "noAction" })
                    end

                    CreateMenu({
                        Base = { Header = {"commonmenu", "interaction_bgd"}, Title = "Recruter un employé", HeaderColor = color },
                        Data = { currentMenu = "Recruter un employé" },
                        Menu = { ["Recruter un employé"] = { b = menuItems } },
                        Events = {
                            onSelected = function(self, menuData, currentButton)
                                if currentButton.value then
                                    CloseMenu()
                                    TriggerServerEvent('Faction:recruitEmployee', currentButton.value)
                                end
                            end
                        }
                    })
                end
            end, playerServerId, playerFaction)
        end
    else
        -- Aucun joueur proche → créer directement le menu
        table.insert(menuItems, { name = "Aucun citoyen trouvé.", action = "noAction" })
        -- CreateMenu({
            -- Base = { Header = {"commonmenu", "interaction_bgd"}, Title = "Recruter un employé", HeaderColor = color },
            -- Data = { currentMenu = "Recruter un employé" },
            -- Menu = { ["Recruter un employé"] = { b = menuItems } },
            -- Events = {
                -- onSelected = function(self, menuData, currentButton)
                    -- rien à faire
                -- end
            -- }
        -- })
    end
end


--  ##########################################################################
--  ##########################################################################
--  #########  Fonction pour ouvrir le menu pour gerer les employés  #########
--  ##########################################################################
--  ##########################################################################

function OpenEmployeeManagementMenu(employeeIdentifier)
    local FactionData = Config.FactionZones[playerFaction]
    local color = FactionData and FactionData.headerColor or {0, 0, 0}
    ESX.TriggerServerCallback('Faction:getEmployees', function(employees)
        local employee = nil
        for i = 1, #employees do
            if employees[i].identifier == employeeIdentifier then
                employee = employees[i]
                break
            end
        end

        if not employee then
            -- ESX.ShowNotification("Employé introuvable ou déconnecté.")
            return
        end

        local menuItems = {
            { name = "Promouvoir l'employé", action = "promoteEmployee_" .. employeeIdentifier },
            { name = "Rétrograder l'employé", action = "demoteEmployee_" .. employeeIdentifier },
            { name = "Virer l'employé", action = "fireEmployee_" .. employeeIdentifier }
            -- { name = "Grade actuel : " .. employee.grade .. " (" .. (employee.grade_label or "Inconnu") .. ")", action = "noAction" }
        }

        CreateMenu({
            Base = { Header = {"commonmenu", "interaction_bgd"}, Title = "Gestion Employé", HeaderColor = color },
            Data = { currentMenu = "Gestion Employé" },
            Menu = { ["Gestion Employé"] = { b = menuItems } },
            Events = {
                onSelected = function(self, menuData, currentButton)
                    local action = currentButton.action
                    local empId = string.match(action, "promoteEmployee_(.*)")
                    if empId then TriggerServerEvent('Faction:promoteEmployee', empId) end

                    empId = string.match(action, "demoteEmployee_(.*)")
                    if empId then TriggerServerEvent('Faction:demoteEmployee', empId) end

                    empId = string.match(action, "fireEmployee_(.*)")
                    if empId then TriggerServerEvent('Faction:fireEmployee', empId) end

                    if action ~= "noAction" then
                        CloseMenu()
                        Citizen.Wait(100) -- attend que le serveur mette à jour la Faction
                        OpenEmployeeManagementMenu(employeeIdentifier) -- rafraîchit instantanément
                    end
                end
            }
        })
    end)
end



--  ##########################################################################
--  ##########################################################################
--  ##############  Affiche le marqueur et vérifie la proximité  #############
--  ##########################################################################
--  ##########################################################################
 


Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        if playerFaction and Config.FactionZones[playerFaction] then
            local FactionData = Config.FactionZones[playerFaction]
            local coords = GetEntityCoords(PlayerPedId())

            -- 🔹 Marker Garage
            if FactionData.BossMenu and playerFaction and playerGrade == "boss" then
                local distBossMenu  = #(coords - FactionData.BossMenu.coords)
                if distBossMenu  < 15.0 then
                    sleep = 0
                    DrawFactionMarker(FactionData.BossMenu)
                    if distBossMenu  < 2.0 then
                        ESX.ShowHelpNotification("Appuyez sur ~INPUT_CONTEXT~ pour ouvrir le Menu Patron")
                        if IsControlJustPressed(0, 38) then
                            OpenBossActionsMenu()
                        end
                    end
                end
            end
        end
        Citizen.Wait(sleep)
    end
end)

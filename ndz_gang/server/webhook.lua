-- ESX = exports["es_extended"]:getSharedObject()

-- local function sendToDiscord(name, message)
    -- local embed = {
        -- {
            -- ["color"] = Config.Color, -- Couleur rouge
            -- ["title"] = Config.NameGang,
            -- ["description"] = message,
            -- ["footer"] = {
            -- ["text"] = "DreamCity le " .. os.date("%d/%m/%Y %H:%M:%S"), -- Ajoute la date et l'heure
            -- }
        -- }
    -- }

    -- PerformHttpRequest(Config.webhookURL, function(err, text, headers) end, 'POST', json.encode({embeds = embed}), {['Content-Type'] = 'application/json'})
-- end


-- server.lua

-- RegisterNetEvent('faction:SendWebhook', function(faction, message)
    -- local src = source
    -- local xPlayer = ESX.GetPlayerFromId(src)

    -- if not Config.FactionZones[faction] then
        -- print(('Tentative de webhook pour faction inexistante: %s'):format(faction))
        -- return
    -- end

    -- local webhookData = Config.FactionZones[faction].Webhook
    -- if not webhookData or not webhookData.webhookURL then return end

    -- local embed = {
        -- {
            -- ["title"] = webhookData.NameGang or "Faction",
            -- ["description"] = message,
            -- ["color"] = webhookData.Color or 16777215,
            -- ["footer"] = {
                -- ["text"] = ("Joueur: %s | ID: %s"):format(xPlayer.getName(), src)
            -- },
            -- ["timestamp"] = os.date("!%Y-%m-%dT%H:%M:%SZ")
        -- }
    -- }

    -- PerformHttpRequest(webhookData.webhookURL, function(err, text, headers)
        -- if err ~= 204 then
            -- print(("[WEBHOOK] Erreur d'envoi (%s): %s"):format(err, text))
        -- end
    -- end, 'POST', json.encode({username = webhookData.NameGang, embeds = embed}), {['Content-Type'] = 'application/json'})
-- end)

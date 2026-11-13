local ESX = nil
local QBCore = nil

CreateThread(function()
    if Config.Framework == 'auto' or Config.Framework == 'esx' then
        if GetResourceState('es_extended') == 'started' then
            pcall(function() ESX = exports['es_extended']:getSharedObject() end)
        end
    end
    if Config.Framework == 'auto' or Config.Framework == 'qb' or Config.Framework == 'qbx' then
        if GetResourceState('qb-core') == 'started' then
            pcall(function() QBCore = exports['qb-core']:GetCoreObject() end)
        elseif GetResourceState('qbx_core') == 'started' then
            pcall(function() QBCore = exports['qb-core']:GetCoreObject() end)
        end
    end
end)

local function GetPlayerJobName(src)
    if ESX then
        local xPlayer = ESX.GetPlayerFromId(src)
        if xPlayer and xPlayer.job then
            return xPlayer.job.name
        end
    elseif QBCore then
        local Player = QBCore.Functions.GetPlayer(src)
        if Player and Player.PlayerData and Player.PlayerData.job then
            return Player.PlayerData.job.name
        end
    end
    return nil
end

local function GetBusinessLabel(src, args)
    local playerJob = GetPlayerJobName(src)
    local jobLower = string.lower(playerJob or "")

    if Config and Config.Locales and Config.Locales[jobLower] then
        return Config.Locales[jobLower].label
    end

    if #args >= 1 then
        local argLower = string.lower(args[1])
        if Config and Config.Locales and Config.Locales[argLower] then
            return Config.Locales[argLower].label
        end
    end

    if playerJob and playerJob ~= "" and playerJob ~= "unemployed" then
        return string.upper(playerJob)
    end

    return nil
end

-- Transmisión de notificación de negocios servidor a todos los clientes
RegisterNetEvent('zyra_notify:server:SendBusinessNotify', function(businessKey, message, nType)
    if not message or message == "" then return end
    TriggerClientEvent('zyra_notify:client:SendBusinessNotify', -1, businessKey, message, nType or "business")
end)

-- Comandos /abrir, /open, /cerrar, /close, /anuncio
local openCmd = (Config.Commands and Config.Commands.open) or 'abrir'
local closeCmd = (Config.Commands and Config.Commands.close) or 'cerrar'
local announceCmd = (Config.Commands and Config.Commands.announce) or 'anuncio'

local function HandleOpenCommand(source, args)
    local src = source
    local label = GetBusinessLabel(src, args)

    if not label then
        TriggerClientEvent('zyra_notify:client:ShowNotification', src, Config.Messages['no_access'], "warning")
        return
    end

    local text = string.format("%s %s", label, Config.Messages['just_opened'])
    TriggerClientEvent('zyra_notify:client:ShowNotification', -1, text, "business")
end

local function HandleCloseCommand(source, args)
    local src = source
    local label = GetBusinessLabel(src, args)

    if not label then
        TriggerClientEvent('zyra_notify:client:ShowNotification', src, Config.Messages['no_access'], "warning")
        return
    end

    local text = string.format("%s %s", label, Config.Messages['just_closed'])
    TriggerClientEvent('zyra_notify:client:ShowNotification', -1, text, "business")
end

RegisterCommand(openCmd, function(source, args) HandleOpenCommand(source, args) end, false)
if openCmd ~= "open" then RegisterCommand("open", function(source, args) HandleOpenCommand(source, args) end, false) end

RegisterCommand(closeCmd, function(source, args) HandleCloseCommand(source, args) end, false)
if closeCmd ~= "close" then RegisterCommand("close", function(source, args) HandleCloseCommand(source, args) end, false) end

RegisterCommand(announceCmd, function(source, args)
    local src = source
    if #args < 1 then
        TriggerClientEvent('zyra_notify:client:ShowNotification', src, Config.Messages['usage_announce'], "warning")
        return
    end

    local label = GetBusinessLabel(src, args)
    local message = ""

    local firstArgLower = string.lower(args[1])
    if Config and Config.Locales and Config.Locales[firstArgLower] then
        table.remove(args, 1)
        message = table.concat(args, " ")
    else
        message = table.concat(args, " ")
    end

    if not message or message == "" then
        TriggerClientEvent('zyra_notify:client:ShowNotification', src, Config.Messages['no_message'], "warning")
        return
    end

    if not label then label = "ANUNCIO" end
    local formattedText = string.format("%s - %s", label, string.upper(message))
    TriggerClientEvent('zyra_notify:client:ShowNotification', -1, formattedText, "business")
end, false)

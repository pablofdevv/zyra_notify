-- =================================================================
-- Zyra Notify - Server Main (Open Source)
-- =================================================================

-- Exportación lado servidor para enviar notificaciones a jugadores
local function ShowNotification(target, text, type, timeout)
    if not target or not text then return end
    TriggerClientEvent('zyra_notifyclientShowNotification', target, text, type or 'inform', timeout or Config.DefaultTimeout or 5000)
end

exports('ShowNotification', ShowNotification)

-- Exportación lado servidor para notificaciones de negocios
local function SendBusinessNotify(target, businessKey, message, type)
    if not message then return end
    TriggerClientEvent('zyra_notifyclientSendBusinessNotify', target or -1, businessKey, message, type or 'business')
end

exports('SendBusinessNotify', SendBusinessNotify)

-- Eventos de red
RegisterNetEvent('zyra_notifyserverShowNotification', function(target, text, type, timeout)
    local src = source
    local recipient = target or src
    ShowNotification(recipient, text, type, timeout)
end)

RegisterNetEvent('zyra_notifyserverSendBusinessNotify', function(businessKey, message, nType)
    SendBusinessNotify(-1, businessKey, message, nType or business)
end)

print('^2[zyra_notify]^7 Server loaded successfully.')

-- Helper para formatear y enviar notificaciones de locales
local function SendBusinessNotify(businessKey, message, nType)
    if not message or message == "" then return end
    
    local businessLabel = string.upper(businessKey or "LOCAL")
    local keyLower = string.lower(businessKey or "")

    if Config and Config.Locales and Config.Locales[keyLower] then
        businessLabel = Config.Locales[keyLower].label or businessLabel
    end

    local msgUpper = string.upper(message)
    local formattedText = ""

    if string.find(msgUpper, "ABIERTO") or string.find(msgUpper, "CERRADO") or string.find(msgUpper, "HA ") then
        if string.find(msgUpper, string.upper(businessLabel)) then
            formattedText = msgUpper
        else
            formattedText = string.format("%s %s", businessLabel, msgUpper)
        end
    else
        formattedText = string.format("%s - %s", businessLabel, msgUpper)
    end
    
    SendNUIMessage({
        action = "SendNotification",
        text = formattedText,
        type = nType or "business",
        timeout = Config.DefaultTimeout or 5000
    })
end

-- Exportación pública
exports('SendBusinessNotify', SendBusinessNotify)

-- Eventos de cliente
RegisterNetEvent('zyra_notify:client:SendBusinessNotify', function(businessKey, message, nType)
    SendBusinessNotify(businessKey, message, nType)
end)

RegisterNetEvent('zyra_notify:client:ShowNotification', function(text, nType, timeout)
    SendNUIMessage({
        action = "SendNotification",
        text = text,
        type = nType or "inform",
        timeout = timeout or Config.DefaultTimeout or 5000
    })
end)

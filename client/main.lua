-- =================================================================
-- Zyra Notify - Client Main (Open Source)
-- =================================================================

local helpCounter = 0
local activeHelps = {}

-- Función para extraer la tecla y texto si viene formateado tipo "[E] Presiona algo"
local function ParseHelpText(key, text)
    if not text and key then
        text = key
        key = "E"
    end

    if text and string.find(text, "%[.-%]") then
        local extractedKey, extractedText = string.match(text, "%[(.-)%]%s*(.+)")
        if extractedKey and extractedText then
            key = string.upper(extractedKey)
            text = extractedText
        end
    end

    return key or "E", text or ""
end

-- Exportación CreateHelp
local function CreateHelp(key, text)
    helpCounter = helpCounter + 1
    local helpId = helpCounter

    local parsedKey, parsedText = ParseHelpText(key, text)

    activeHelps[helpId] = {
        key = parsedKey,
        text = parsedText
    }

    SendNUIMessage({
        action = 'CreateHelp',
        id = helpId,
        key = parsedKey,
        text = parsedText
    })

    return helpId
end
exports('CreateHelp', CreateHelp)

-- Exportación UpdateHelp
local function UpdateHelp(id, key, text)
    if not id then return end
    local parsedKey, parsedText = ParseHelpText(key, text)

    if activeHelps[id] then
        activeHelps[id].key = parsedKey
        activeHelps[id].text = parsedText
    end

    SendNUIMessage({
        action = 'UpdateHelp',
        id = id,
        key = parsedKey,
        text = parsedText
    })
end
exports('UpdateHelp', UpdateHelp)

-- Exportación RemoveHelp
local function RemoveHelp(id)
    if not id then return end
    activeHelps[id] = nil

    SendNUIMessage({
        action = 'RemoveHelp',
        id = id
    })
end
exports('RemoveHelp', RemoveHelp)

local function ClearAllHelps()
    for helpId in pairs(activeHelps) do
        RemoveHelp(helpId)
    end

    SendNUIMessage({
        action = 'ClearAllHelps',
    })
end
exports('ClearAllHelps', ClearAllHelps)

-- Exportación ShowNotification
local function ShowNotification(text, type, timeout)
    if not text or text == "" then return end
    SendNUIMessage({
        action = 'SendNotification',
        text = text,
        type = type or 'inform',
        timeout = timeout or Config.DefaultTimeout or 5000
    })
end
exports('ShowNotification', ShowNotification)

-- Eventos de cliente
RegisterNetEvent('zyra_notify:client:ShowNotification', function(text, type, timeout)
    ShowNotification(text, type, timeout)
end)

print('^2[zyra_notify]^7 Client Main loaded successfully.')

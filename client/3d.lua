-- =================================================================
-- Zyra Notify - Client 3D & UI Helpers (Open Source)
-- =================================================================

-- Monitoreo de menú de pausa para ocultar Text UI
CreateThread(function()
    local isPaused = false
    while true do
        Wait(500)
        local paused = IsPauseMenuActive()
        if paused ~= isPaused then
            isPaused = paused
            SendNUIMessage({
                action = 'TickHelp',
                hide = isPaused
            })
        end
    end
end)

-- Helper de 3D Text UI / DrawText flotante si se requiere en el mundo
function DrawText3D(x, y, z, text)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    if onScreen then
        SetTextScale(0.35, 0.35)
        SetTextFont(4)
        SetTextProportional(1)
        SetTextColour(255, 255, 255, 215)
        SetTextEntry("STRING")
        SetTextCentre(1)
        AddTextComponentString(text)
        DrawText(_x, _y)
        local factor = (string.len(text)) / 370
        DrawRect(_x, _y + 0.0125, 0.015 + factor, 0.03, 0, 0, 0, 75)
    end
end

print('^2[zyra_notify]^7 Client 3D loaded successfully.')

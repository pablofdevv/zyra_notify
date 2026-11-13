Config = {}

-- Framework detector: 'auto', 'esx', 'qb', 'qbx', 'standalone'
Config.Framework = 'auto'

-- Configuración de Notificaciones
Config.DefaultTimeout = 5000

-- Comandos de Negocios / Locales
Config.Commands = {
    open = 'abrir',       -- Comando para abrir negocio (ej. /abrir o /open)
    close = 'cerrar',     -- Comando para cerrar negocio (ej. /cerrar o /close)
    announce = 'anuncio' -- Comando para anuncios (ej. /anuncio [mensaje])
}

-- Configuración de Locales y Negocios
Config.Locales = {
    ['mechanic'] = {
        label = "MECÁNICO",
        job = "mechanic",
        icon = "fas fa-wrench"
    },
    ['bennys'] = {
        label = "BENNY'S",
        job = "bennys",
        icon = "fas fa-car"
    },
    ['police'] = {
        label = "POLICÍA",
        job = "police",
        icon = "fas fa-shield-alt"
    },
    ['ambulance'] = {
        label = "EMS / HOSPITAL",
        job = "ambulance",
        icon = "fas fa-user-md"
    },
    ['taxi'] = {
        label = "TAXI",
        job = "taxi",
        icon = "fas fa-taxi"
    },
    ['burgershot'] = {
        label = "BURGER SHOT",
        job = "burgershot",
        icon = "fas fa-hamburger"
    },
    ['vanilla'] = {
        label = "VANILLA UNICORN",
        job = "vanilla",
        icon = "fas fa-cocktail"
    },
    ['cardealer'] = {
        label = "CONCESIONARIO",
        job = "cardealer",
        icon = "fas fa-car-side"
    },
    ['bahama'] = {
        label = "BAHAMA MAMAS",
        job = "bahama",
        icon = "fas fa-glass-cheers"
    }
}

-- Textos del Sistema
Config.Messages = {
    ['just_opened'] = 'HA ABIERTO',
    ['just_closed'] = 'HA CERRADO',
    ['no_access'] = 'NO TIENES PERMISO EN NINGÚN LOCAL',
    ['no_message'] = 'DEBES ESCRIBIR UN MENSAJE PARA EL ANUNCIO',
    ['usage_announce'] = 'USO: /ANUNCIO [MENSAJE]'
}

# zyra_notify

Sistema de notificaciones y Text UI para FiveM (`zyra_notify`, versión 1.0.0, autor "Zyra Store"). Según el manifiesto, la descripción es "Zyra Notification & Text UI System (Multi-Framework)".

## Características

- Notificaciones centradas en la parte superior con tipos `inform`, `success`, `error`, `warning` y `business`.
- Text UI fija centrada en la parte inferior, con tecla y texto, que se crea, actualiza y elimina por ID.
- Notificaciones de locales (negocios) con comandos `/abrir`, `/cerrar` y `/anuncio`, configurables en `config.lua`.
- Detección de framework automática (`Config.Framework = 'auto'`), con soporte para ESX, QB y QBX según `config.lua`.
- Notificaciones de prueba en `custom/main.lua`.

## Dependencias

No declara dependencias en `fxmanifest.lua`. Para la detección de framework, `Config.Framework` admite `esx`, `qb`, `qbx` o `standalone`. El recurso no requiere ox_lib ni oxmysql.

## Requisitos

- Servidor FiveM con `fx_version 'cerulean'`, `game 'gta5'` y `lua54 'yes'`.
- Ningún framework obligatorio.

## Instalación

1. Copia la carpeta `zyra_notify` en tu directorio de recursos.
2. Añade a `server.cfg`:

```
ensure zyra_notify
```

3. Para sustituir las notificaciones de un framework (QBCore, ESX u ox_lib), sigue los pasos de `Install.txt`. Ese archivo solo contiene la guía para QBCore; el apartado de ESX está vacío.

La instalación no se ha probado en un servidor FiveM.

## Configuración

- `config.lua`:
  - `Config.Framework`: detección del framework (`auto`, `esx`, `qb`, `qbx`, `standalone`).
  - `Config.DefaultTimeout`: duración por defecto de las notificaciones (ms).
  - `Config.Commands`: nombres de los comandos `open`, `close` y `announce`.
  - `Config.Locales`: locales con `label`, `job` e `icon`.
- `custom/main.lua` y `custom/business.lua` están excluidos de escrow en el manifiesto.

## Uso

Exports de cliente (`client/main.lua`):

- `CreateHelp(tecla, texto)` devuelve un ID.
- `UpdateHelp(id, tecla, texto)`.
- `RemoveHelp(id)`.
- `ClearAllHelps()`.
- `ShowNotification(texto, tipo, tiempoMs)`.

Exports de servidor:

- `ShowNotification(target, texto, tipo, timeout)` (ver Estado).
- `SendBusinessNotify(target, businessKey, mensaje, tipo)` (ver Estado).

Eventos de cliente:

- `zyra_notify:client:ShowNotification` (texto, tipo, timeout).
- `zyra_notify:client:SendBusinessNotify` (businessKey, mensaje, tipo).

Eventos de servidor:

- `zyra_notify:server:SendBusinessNotify` (businessKey, mensaje, tipo), en `server/business.lua`.

Comandos de negocio (`server/business.lua`): `/abrir` o `/open`, `/cerrar` o `/close` y `/anuncio [mensaje]`. Los nombres se toman de `Config.Commands`.

Comandos de prueba en `custom/main.lua`: `test-key`, `notify-success`, `notify-warning`, `notify-error`, `notify-business` y `notify`.

## Estructura

```
zyra_notify/
├── config.lua                 Configuración compartida
├── fxmanifest.lua
├── client/main.lua            Text UI, notificaciones y exports de cliente
├── client/3d.lua              Recurso de cliente incluido en el manifiesto (no revisado)
├── custom/main.lua            Comandos de prueba
├── custom/business.lua        Notificaciones de negocio en cliente
├── server.lua                 Exports y eventos de servidor
├── server/business.lua        Comandos de negocio y eventos de servidor
├── html/                      Interfaz NUI (ui.html, css, js, fuentes)
├── Install.txt                Guía de integración con QBCore
└── README.md
```

## Estado

- En `server.lua`, los nombres de los eventos internos no tienen el separador `:`: `zyra_notifyclientShowNotification`, `zyra_notifyclientSendBusinessNotify`, `zyra_notifyserverShowNotification` y `zyra_notifyserverSendBusinessNotify`. El cliente escucha `zyra_notify:client:ShowNotification`, por lo que el export de servidor `ShowNotification` no llega al cliente como está escrito.
- En `server.lua`, `SendBusinessNotify` está definido en el propio archivo y también en `server/business.lua` (con otra firma) y en `custom/business.lua` (cliente). Hay que unificar las firmas.
- En `server.lua`, el evento `zyra_notifyserverSendBusinessNotify` usa `nType or business`. `business` no está definido en el archivo.
- Los comandos de prueba de `custom/main.lua` están en `client_scripts` y se cargan con el recurso. Hay que retirarlos antes de un despliegue de producción.
- No verificado: ejecución en FiveM, funcionamiento de la detección de framework y la integración con QBCore descrita en `Install.txt`.

## Licencia

El propietario (Zyra Store) todavía no ha definido la licencia de este recurso.

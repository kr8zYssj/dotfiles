-- Variables globales (disponibles para binds.lua y otros módulos)
mainMod     = "SUPER"
terminal    = "kitty"
filemanager = "thunar"
menu        = "wofi --show drun"

-- Variables de entorno y configuración general
hl.env("XDG_RUNTIME_DIR", "/run/user/1000")

hl.config({
  ecosystem = {
    no_update_news = true,
  },
})

-- Importar los módulos en Lua (en lugar de 'source = ...')
require("modules.monitor")
require("modules.input")
require("modules.appearence")
require("modules.windowrules")
require("modules.binds")
require("modules.exec")
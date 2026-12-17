-- Variables de Entorno
hl.env("XCURSOR_SIZE", "18")
hl.env("HYPRCURSOR_SIZE", "18")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")

hl.config({
  cursor = {
    sync_gsettings_theme = true,
    enable_hyprcursor = true,
  },

general = {
    gaps_in = 0,
    gaps_out = 0,
    border_size = 2,
    resize_on_border = false,
    allow_tearing = false,
    layout = "dwindle",

    col = {
      active_border = {
        colors = { "rgba(8e0000ff)", "rgba(8e0000ff)" },
        angle = 45,
      },
      inactive_border = 0x595959AA,
    },
  },

  decoration = {
    rounding = 0,
    active_opacity = 1.0,
    inactive_opacity = 0.8,

    shadow = {
      enabled = false,
    },
    blur = {
      enabled = false,
    },
  },

  animations = {
    enabled = false,
  },

  misc = {
    force_default_wallpaper = 0,
    disable_hyprland_logo = true,
  },
})
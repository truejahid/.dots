-- Refer to https://wiki.hypr.land/configuring/core/config-options/

hl.config({
  general = {
    border_size = 1,

    col = {
      active_border   = "rgba(c6c6c6ee)",
      inactive_border = "rgba(323437aa)",
    },

    gaps_in  = 5,
    gaps_out = 0,

    layout = "dwindle",
  },

  decoration = {
    rounding       = 0,
    rounding_power = 2,

    active_opacity   = 1.0,
    inactive_opacity = 1.0,

    blur   = { enabled = false },
    shadow = { enabled = false },
  },

  animations = { enabled = false },

  -- See https://wiki.hypr.land/configuring/layouts/ for more
  dwindle   = { preserve_split = true },
  master    = { new_status = "master" },
  scrolling = { fullscreen_on_one_column = true },

  misc = {
    font_family              = "JetBrainsMono Nerd Font",
    force_default_wallpaper  = 0,
    disable_hyprland_logo    = true,
    disable_splash_rendering = true,
    background_color         = "rgba(080808ff)",
  },

  layers = { allow_new_top_layers_over_existing_fullscreen = true },
})

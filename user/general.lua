-- See: https://wiki.hypr.land/Configuring/Basics/Variables/#general

-- Colors are generated with matugen
local hasColors, colors = pcall(dofile, os.getenv("HOME").."/.config/bashelle/matugen/colors/hypr/colors.lua")

-- Appearance
hl.config({
  general = {
    gaps_in     = 5,
    gaps_out    = 20,
    border_size = 2,
    resize_on_border = true,

    col         = {
      active_border = hasColors and colors.primary or "rgba(33ccffee)"
    },
    layout      = "dwindle"
  },
  decoration = {
    rounding         = 10,
    rounding_power   = 2,

    active_opacity   = 1.0,
    inactive_opacity = 1.0,

    shadow           = {
      enabled      = true,
      range        = 4,
      render_power = 3,
      color        = 0xee1a1a1a,
    },

    blur             = {
      enabled  = true,
      size     = 3,
      passes   = 1,
      vibrancy = 0.1696,
    },
  }
})

-- Other config
hl.config({
  misc = {
    disable_hyprland_logo = true,
    -- Some MP games crashes on lower FPS..
    -- it may be useful set this to 30.
    -- (Default is 15)
    render_unfocused_fps = 30,
    middle_click_paste   = true
  },
  dwindle = {
    preserve_split = true
  },
  scrolling = {
    direction = "right"
  }
})

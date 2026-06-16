local kb             = {}

local mainMod        = "SUPER"
local vars           = {
  terminal     = "kitty",
  file_manager = "nautilus",
  launcher     = "(pgrep fuzzel && pkill fuzzel) || fuzzel"
}


-- Exec
kb.open_terminal     = hl.bind(mainMod .. "+Q",       hl.dsp.exec_cmd(vars.terminal))
kb.open_file_manager = hl.bind(mainMod .. "+E",       hl.dsp.exec_cmd(vars.file_manager))
kb.open_launcher     = hl.bind(mainMod.."+"..mainMod.."_L", hl.dsp.exec_cmd(vars.launcher))
kb.screenshot        = hl.bind(mainMod .. "+CTRL+S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | swappy -f -"))
kb.session_exit      = hl.bind(mainMod .. "+ESCAPE",  hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

-- Windows
kb.close_window      = hl.bind(mainMod .. "+C",      hl.dsp.window.close())
kb.toggle_float      = hl.bind(mainMod .. "+V",      hl.dsp.window.float({ action = "toggle" }))
kb.toggle_pseudo     = hl.bind(mainMod .. "+P",      hl.dsp.window.pseudo())
kb.toggle_split      = hl.bind(mainMod .. "+J",      hl.dsp.layout("togglesplit")) -- dwindle only
kb.maximize          = hl.bind(mainMod .. "+RETURN", hl.dsp.window.fullscreen({ mode = "maximized" })) 
kb.focus_left        = hl.bind(mainMod .. "+left",   hl.dsp.focus({ direction = "left"  }))
kb.focus_right       = hl.bind(mainMod .. "+right",  hl.dsp.focus({ direction = "right" }))
kb.focus_up          = hl.bind(mainMod .. "+up",     hl.dsp.focus({ direction = "up"    }))
kb.focus_down        = hl.bind(mainMod .. "+down",   hl.dsp.focus({ direction = "down"  }))
kb.fullscreen        = hl.bind("F11", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

-- Mouse
kb.drag_window       = hl.bind(mainMod .. "+mouse:272",   hl.dsp.window.drag(), { mouse = true })
kb.resize_window     = hl.bind(mainMod .. "+mouse:273",   hl.dsp.window.resize(), { mouse = true })
kb.wheel_down        = hl.bind(mainMod .. "+mouse_down",  hl.dsp.focus({ workspace = "e-1" }), { mouse = true })
kb.wheel_up          = hl.bind(mainMod .. "+mouse_up",    hl.dsp.focus({ workspace = "e+1" }), { mouse = true })

-- Workspaces
kb.move_next         = hl.bind(mainMod .. "+period",   hl.dsp.focus({ workspace = "e+1" }))
kb.move_prev         = hl.bind(mainMod .. "+comma",    hl.dsp.focus({ workspace = "e-1" }))
kb.toggle_special    = hl.bind(mainMod .. "+S",        hl.dsp.workspace.toggle_special("magic"))
kb.move_to_special   = hl.bind(mainMod .. "+SHIFT+S", hl.dsp.window.move({ workspace = "special:magic" }))

for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(mainMod .. "+" .. key,       hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. "+SHIFT+" .. key, hl.dsp.window.move({ workspace = i }))
end

-- Misc
kb.volume_up   = hl.bind("XF86AudioRaiseVolume",
  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
  { locked = true, repeating = true })

kb.volume_down = hl.bind("XF86AudioLowerVolume",
  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
  { locked = true, repeating = true })

kb.mute_volume = hl.bind("XF86AudioMute",
  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
  { locked = true, repeating = true })

kb.mute_mic    = hl.bind("XF86AudioMicMute",
  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
{ locked = true, repeating = true })

kb.bright_up   = hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),
  { locked = true, repeating = true })

kb.bright_down = hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),
  { locked = true, repeating = true })

-- Requires playerctl
kb.next_audio  = hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"), { locked = true })
kb.pause_audio = hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
kb.play_audio  = hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
kb.prev_audio  = hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"), { locked = true })

return kb
local wezterm = require("wezterm")

return {
  -- FORCE SAFE MODE RENDERING
  front_end = "Software",
  webgpu_preferred_adapter = {
    backend = "OpenGL",
  },
  enable_wayland = false,
  term = "xterm-256color",

  -- Explicitní shell (občas to pomáhá)
  default_prog = { "/bin/bash", "-l" },

  -- Barvy (jen aby bylo vidět, že render jede)
  color_scheme = "Gruvbox Dark",

  font = wezterm.font("MesloLGS NF"),
  font_size = 12.0,

  -- Splity
  keys = {
    { key = "d", mods = "CTRL|SHIFT", action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
    { key = "a", mods = "CTRL|SHIFT", action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }) },
    { key = "h", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Left") },
    { key = "j", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Down") },
    { key = "k", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Up") },
    { key = "l", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Right") },
  },

  window_background_opacity = 0.95,
}

local wezterm = require 'wezterm'

local config = {}

if wezterm.config_builder then
  config = wezterm.config_builder()
end

config.window_background_image = 'C:\\Users\\LENOVO\\aot.jpg'
config.window_background_image_hsb = { brightness = 0.1 }
config.default_prog = { 'C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe' }
config.default_cwd = 'C:\\Projects'
config.font_size = 9
config.color_scheme = 'Bright Lights'
config.enable_tab_bar = false
config.use_fancy_tab_bar = false
config.window_padding = {
  left = 0,
  right = 0,
  top = 0,
  bottom = 0,
}



config.keys = {

  -- Pane navigation (Vim style)
  {
    key = "h",
    mods = "CTRL",
    action = wezterm.action.ActivatePaneDirection "Left",
  },
  {
    key = "j",
    mods = "CTRL",
    action = wezterm.action.ActivatePaneDirection "Down",
  },
  {
    key = "k",
    mods = "CTRL",
    action = wezterm.action.ActivatePaneDirection "Up",
  },
  {
    key = "l",
    mods = "CTRL",
    action = wezterm.action.ActivatePaneDirection "Right",
  },

  -- Pane resize (Shift ile büyüt/küçült)
  {
    key = "h",
    mods = "CTRL|SHIFT",
    action = wezterm.action.AdjustPaneSize { "Left", 5 },
  },
  {
    key = "j",
    mods = "CTRL|SHIFT",
    action = wezterm.action.AdjustPaneSize { "Down", 5 },
  },
  {
    key = "k",
    mods = "CTRL|SHIFT",
    action = wezterm.action.AdjustPaneSize { "Up", 5 },
  },
  {
    key = "l",
    mods = "CTRL|SHIFT",
    action = wezterm.action.AdjustPaneSize { "Right", 5 },
  },
  {
    key = "h",
    mods = "CTRL|ALT",
    action = wezterm.action.SplitPane {
      direction = "Left",
      size = {Percent = 50},
    },
  },
  {
    key = "j",
    mods = "CTRL|ALT",
    action = wezterm.action.SplitPane {
      direction = "Down",
      size = {Percent = 50},
    },
  },
  {
    key = "k",
    mods = "CTRL|ALT",
    action = wezterm.action.SplitPane {
      direction = "Up",
      size = {Percent = 50},
    },
  },
  {
    key = "l",
    mods = "CTRL|ALT",
    action = wezterm.action.SplitPane {
      direction = "Right",
      size = {Percent = 50},
    },
  },
  {
      key = "x",
      mods = "CTRL|ALT",
      action = wezterm.action.CloseCurrentPane {confirm = false},
  },
}

return config

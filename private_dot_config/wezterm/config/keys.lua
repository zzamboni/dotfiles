local act = require('wezterm').action
local M = {}

function M.apply(config)
  config.keys = {
    { key = 'Tab', mods = 'CTRL', action = act.ActivatePaneDirection 'Next' },
    {
      key = 'x', mods = 'CTRL',
      action = act.ActivateKeyTable { name = 'ctrl_x', one_shot = true },
    },
    { key = ']', mods = 'SUPER|SHIFT', action = act.ActivateTabRelative(1) },
    { key = '[', mods = 'SUPER|SHIFT', action = act.ActivateTabRelative(-1) },
    { key = 't', mods = 'CTRL', action = act.SpawnTab 'CurrentPaneDomain' },
  }
  config.key_tables = {
    ctrl_x = {
      { key = 'o', action = act.ActivatePaneDirection 'Next' },
      { key = '2', action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
      { key = '3', action = act.SplitVertical { domain = 'CurrentPaneDomain' } },
      { key = 'x', mods = 'CTRL', action = act.SendKey { key = 'x', mods = 'CTRL' } },
    },
  }

  -- Equivalent to macos-option-as-alt; harmless on Linux.
  config.send_composed_key_when_left_alt_is_pressed = false
  config.send_composed_key_when_right_alt_is_pressed = false

end

return M

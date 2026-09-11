local act = require('wezterm').action
local M = {}

function M.apply(config)
  config.mouse_bindings = {}
  for _, mods in ipairs { 'NONE', 'SHIFT' } do
    for streak = 1, 3 do
      table.insert(config.mouse_bindings, {
        event = { Up = { streak = streak, button = 'Left' } },
        mods = mods,
        action = act.CompleteSelection 'Clipboard',
      })
    end
  end

end

return M

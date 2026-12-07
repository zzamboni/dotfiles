local wezterm = require 'wezterm'
local M = {}

function M.apply(config)
  config.font = wezterm.font 'Fira Code Nerd Font'
  config.font_size = 12

  config.color_scheme = 'GruvboxDark'

  -- Ghostty's default palette (no theme is enabled in its config).
  -- config.colors = {
  --   foreground = '#ffffff',
  --   background = '#282c34',
  --   cursor_bg = '#ffffff',
  --   cursor_fg = '#282c34',
  --   cursor_border = '#ffffff',
  --   -- Approximate cell-color reversal using the default foreground/background.
  --   selection_fg = '#282c34',
  --   selection_bg = '#ffffff',
  --   ansi = {
  --     '#1d1f21', '#cc6666', '#b5bd68', '#f0c674',
  --     '#81a2be', '#b294bb', '#8abeb7', '#c5c8c6',
  --   },
  --   brights = {
  --     '#666666', '#d54e53', '#b9ca4a', '#e7c547',
  --     '#7aa6da', '#c397d8', '#70c0b1', '#eaeaea',
  --   },
  -- }
  -- config.window_padding = { left = 2, right = 2, top = 2, bottom = 2 }

  -- WezTerm cannot hide the titlebar only while maximized; keep it hidden.
  config.window_decorations = 'RESIZE'
  config.hide_tab_bar_if_only_one_tab = false
  config.use_fancy_tab_bar = true
  config.tab_bar_at_bottom = false

  -- Elvish renders the Starship remote as [icon host/path]. Link the label.
  local rules = wezterm.default_hyperlink_rules()
  table.insert(rules, 1, {
    regex = [=[\[[] ((?:[\w.-]+|\[[a-fA-F0-9:]+\])(?::\d+)?(?:/[^\s\]]*)?)\]]=],
    format = 'https://$1',
    highlight = 1,
  })
  config.hyperlink_rules = rules

end

return M

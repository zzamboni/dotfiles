local wezterm = require 'wezterm'
local M = {}

-- Request more width than a typical window can give a tab. The fancy renderer
-- clips each title to its equal share in pixels, including on window resize.
-- Padding on the right keeps the title visible when the text is clipped.
local padding = string.rep(' ', 1024)

function M.apply(config)
  config.use_fancy_tab_bar = true
  -- The fancy renderer counts the + button as a tab when dividing the width.
  config.show_new_tab_button_in_tab_bar = false

  wezterm.on('format-tab-title', function(tab, tabs, panes, effective_config)
    if not effective_config.use_fancy_tab_bar then
      return nil
    end

    local title = tab.tab_title
    if not title or title == '' then
      title = tab.active_pane.title
    end

    if effective_config.show_tab_index_in_tab_bar then
      local base = effective_config.tab_and_split_indices_are_zero_based and 0 or 1
      title = tostring(tab.tab_index + base) .. ': ' .. title
    end

    -- max_width is a retro-bar cell limit, not the fancy bar's pixel limit.
    return title .. padding
  end)
end

return M

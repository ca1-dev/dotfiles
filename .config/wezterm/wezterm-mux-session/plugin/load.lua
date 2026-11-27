local wezterm = require('wezterm')
local mux = wezterm.mux

local M = {}

local function setup_tab(saved_tab, tab)
    -- assume there is exactly 1 pane
    local pane = tab:panes()[1]
    local active_pane = nil

    for i, saved_pane in ipairs(saved_tab.panes) do
        if i > 1 then pane = pane:split { cwd = saved_pane.cwd } end

        -- we can't change the pane ids, so they will be different from the
        -- saved ones
        if saved_pane.id == saved_tab.active_pane_id then active_pane = pane end
    end

    if active_pane then active_pane:activate() end
end

local function setup_window(saved_window)
    local tab, _, window = mux.spawn_window {
        workspace = saved_window.workspace,
        cwd = saved_window.tabs[1].panes[1].cwd,
    }

    for i, saved_tab in ipairs(saved_window.tabs) do
        -- window starts out with 1 tab already
        if i > 1 then
            tab, _, _ = window:spawn_tab {
                cwd = saved_tab.panes[1].cwd,
            }
        end

        setup_tab(saved_tab, tab)
    end
end

M.load = function(session)
    for _, saved_window in ipairs(session) do
        setup_window(saved_window)
    end
end

return M

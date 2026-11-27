local wezterm = require('wezterm')
local session = require('wezterm-mux-session.plugin.init')

local M = {}

wezterm.on('mux-startup', function()
    local sesh = session.read_from_file(wezterm.home_dir ..
        '/.config/wezterm/state.json')

    session.load(sesh)
end)

local keys = {
    {
        key = 'z',
        mods = 'LEADER',
        action = wezterm.action_callback(
            function(window, pane)
                session.write_to_file(
                    wezterm.home_dir .. '/.config/wezterm/state.json',
                    session.capture()
                )
            end
        ),
    },
}

M.apply = function(config)
    for _, v in pairs(keys) do
        table.insert(config.keys, v)
    end
end

return M

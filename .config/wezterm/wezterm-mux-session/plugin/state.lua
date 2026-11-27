local wezterm = require('wezterm')

local M = {}

---write the state of a mux server to a file
M.write_state = function(filename, state)
    local file = assert(io.open(filename, 'w'))
    file:write(wezterm.json_encode(state))
    file:close()
end

---read the state of a mux server from a file
M.read_state = function(filename)
    local file = io.open(filename, 'r')

    if not file then return nil end

    local contents = file:read('*a')
    file:close()

    return wezterm.json_parse(contents)
end

return M

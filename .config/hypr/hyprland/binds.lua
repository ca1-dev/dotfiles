local programs = require('hyprland.programs')

-- binds
local mainMod = 'SUPER'

-- switch workspaces with mainMod + [0-9]
hl.bind(mainMod .. '+ 1', hl.dsp.focus { workspace = 1 })
hl.bind(mainMod .. '+ 2', hl.dsp.focus { workspace = 2 })
hl.bind(mainMod .. '+ 3', hl.dsp.focus { workspace = 3 })
hl.bind(mainMod .. '+ 4', hl.dsp.focus { workspace = 4 })
hl.bind(mainMod .. '+ 5', hl.dsp.focus { workspace = 5 })
hl.bind(mainMod .. '+ 6', hl.dsp.focus { workspace = 6 })
hl.bind(mainMod .. '+ 7', hl.dsp.focus { workspace = 7 })
hl.bind(mainMod .. '+ 8', hl.dsp.focus { workspace = 8 })
hl.bind(mainMod .. '+ 9', hl.dsp.focus { workspace = 9 })

-- move active window to a workspace with mainMod + SHIFT + [0-9]
local win = hl.dsp.window
hl.bind(mainMod .. '+ SHIFT + 1', win.move { workspace = 1, follow = false })
hl.bind(mainMod .. '+ SHIFT + 2', win.move { workspace = 2, follow = false })
hl.bind(mainMod .. '+ SHIFT + 3', win.move { workspace = 3, follow = false })
hl.bind(mainMod .. '+ SHIFT + 4', win.move { workspace = 4, follow = false })
hl.bind(mainMod .. '+ SHIFT + 5', win.move { workspace = 5, follow = false })
hl.bind(mainMod .. '+ SHIFT + 6', win.move { workspace = 6, follow = false })
hl.bind(mainMod .. '+ SHIFT + 7', win.move { workspace = 7, follow = false })
hl.bind(mainMod .. '+ SHIFT + 8', win.move { workspace = 8, follow = false })
hl.bind(mainMod .. '+ SHIFT + 9', win.move { workspace = 9, follow = false })

-- scroll through workspaces with mainMod + arrow keys
hl.bind(mainMod .. '+ RIGHT', hl.dsp.focus { workspace = 'e+1' })
hl.bind(mainMod .. '+ LEFT', hl.dsp.focus { workspace = 'e-1' })

-- move focus, move window, resize window with mainMod + vim keys
hl.bind(mainMod .. '+ h', hl.dsp.focus { direction = 'left' })
hl.bind(mainMod .. '+ l', hl.dsp.focus { direction = 'right' })
hl.bind(mainMod .. '+ k', hl.dsp.focus { direction = 'up' })
hl.bind(mainMod .. '+ j', hl.dsp.focus { direction = 'down' })

hl.bind(mainMod .. '+ SHIFT + h', win.swap { direction = 'left' })
hl.bind(mainMod .. '+ SHIFT + l', win.swap { direction = 'right' })
hl.bind(mainMod .. '+ SHIFT + k', win.swap { direction = 'up' })
hl.bind(mainMod .. '+ SHIFT + j', win.swap { direction = 'down' })

hl.bind(mainMod .. '+ CTRL + h', win.resize { x = -10, y = 0, relative = true })
hl.bind(mainMod .. '+ CTRL + l', win.resize { x = 10, y = 0, relative = true })
hl.bind(mainMod .. '+ CTRL + k', win.resize { x = 0, y = -10, relative = true })
hl.bind(mainMod .. '+ CTRL + j', win.resize { x = 0, y = 10, relative = true })

-- modify existing windows
hl.bind(mainMod .. '+ SHIFT + c', win.close())
hl.bind(mainMod .. '+ CTRL + SPACE', win.float())
hl.bind(mainMod .. ' + f', win.fullscreen())
hl.bind(mainMod .. ' + m', win.fullscreen { mode = 1 })

-- modify layout of existing windows
hl.bind(mainMod .. '+ SHIFT + RETURN', hl.dsp.layout('swapwithmaster'))
hl.bind(mainMod .. '+ SHIFT + EQUAL', hl.dsp.layout('addmaster'))
hl.bind(mainMod .. '+ SHIFT + MINUS', hl.dsp.layout('removemaster'))
hl.bind(mainMod .. '+ EQUAL', hl.dsp.layout('mfact exact 0.5'))
hl.bind(mainMod .. '+ SPACE', hl.dsp.layout('orientationnext'))
hl.bind(mainMod .. '+ SHIFT + SPACE', hl.dsp.layout('orientationprev'))

-- minimise windows to a special workspace
hl.bind(mainMod .. '+ n', win.move
    { workspace = 'special:minimised', follow = false }
)
hl.bind(mainMod .. '+ n', win.move { workspace = '+0' })
hl.bind(mainMod .. '+ SHIFT + n', hl.dsp.workspace.toggle_special('minimised'))

-- exit, reload wallpaper, lock
hl.bind(mainMod .. '+ CTRL + Q', hl.dsp.exit())
hl.bind(mainMod .. '+ CTRL + R', hl.dsp.exec_cmd(programs.reload_wallpaper))
hl.bind(mainMod .. '+ SHIFT + ESCAPE', hl.dsp.exec_cmd('hyprlock'))

-- launch stuff
hl.bind(mainMod .. ' + RETURN', hl.dsp.exec_cmd(programs.terminal))
hl.bind(mainMod .. ' + B', hl.dsp.exec_cmd(programs.browser))
hl.bind('ALT + SPACE', hl.dsp.exec_cmd(programs.launcher))
hl.bind(mainMod .. '+ SHIFT + s', hl.dsp.exec_cmd(programs.screenshot))
hl.bind(mainMod .. '+ CTRL + i', hl.dsp.exec_cmd(programs.color_picker))

-- adjust volume with keyboard
local exec = hl.dsp.exec_cmd
hl.bind('XF86AudioRaiseVolume', exec('wpctl set-volume @DEFAULT_SINK@ 2%+'))
hl.bind('XF86AudioLowerVolume', exec('wpctl set-volume @DEFAULT_SINK@ 2%-'))
hl.bind('XF86AudioMute', exec('wpctl set-mute @DEFAULT_SINK@ toggle'))

-- move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. ' + mouse:272', win.drag(), { mouse = true })
hl.bind(mainMod .. ' + mouse:273', win.resize(), { mouse = true })

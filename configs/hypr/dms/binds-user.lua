-- Personal bindings, loaded after dms/binds.lua.
-- Known issue: SUPER+Space, V, X and Q are also bound in binds.lua, so each is
-- registered twice. Untested fix: uncomment these four lines.
-- hl.unbind("SUPER + Space")
-- hl.unbind("SUPER + V")
-- hl.unbind("SUPER + X")
-- hl.unbind("SUPER + Q")

-- Custom Hyprland keybindings

-- Remove conflicting DMS defaults
hl.unbind("SUPER + Return")
hl.unbind("SUPER + D")
hl.unbind("SUPER + L")

-- Applications
hl.bind("SUPER + Return", hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + E", hl.dsp.exec_cmd("dolphin"))
hl.bind("SUPER + D", hl.dsp.exec_cmd("wofi --show drun"))

-- Window management
hl.bind("SUPER + Q", hl.dsp.window.close())

-- Lock screen
hl.bind("SUPER + L", hl.dsp.exec_cmd("dms ipc call lock lock"))

-- DMS features
hl.bind("SUPER + Space", hl.dsp.exec_cmd("dms ipc call spotlight toggle"))
hl.bind("SUPER + V", hl.dsp.exec_cmd("dms ipc call clipboard toggle"))
hl.bind("SUPER + X", hl.dsp.exec_cmd("dms ipc call powermenu toggle"))

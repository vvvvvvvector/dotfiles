-- General key bindings. Modules bind their own actions in <module>/keymaps.lua;
-- the Rex defaults these replace are removed in unbinds.lua.

-- -----------------------------------------------------------------------------
-- Prefix
-- -----------------------------------------------------------------------------

local leader = require("leader")
local P = leader.prefix

-- Press the prefix twice to send a literal ctrl+a to the terminal.
rex.bind(P .. leader.key, "pane.send_key", { key = leader.key })

-- -----------------------------------------------------------------------------
-- App, sessions
-- -----------------------------------------------------------------------------

rex.bind(P .. "shift+;", "client.palette.toggle")
rex.bind(P .. "r", "client.config.reload")
rex.bind(P .. "b", "client.sidebar.toggle")
rex.bind(P .. "a", "client.sidebar.activity.toggle")
rex.bind(P .. ".", "pane.view_activity")

rex.bind(P .. "shift+c", "session.new")
rex.bind(P .. "shift+4", "session.rename")
rex.bind(P .. "s", "session.switch")

rex.bind(P .. "shift+9", "session.previous")
rex.bind(P .. "shift+0", "session.next")

-- -----------------------------------------------------------------------------
-- Tabs
-- -----------------------------------------------------------------------------

rex.bind(P .. "c", "client.tab.new")
rex.bind(P .. ",", "client.tab.rename")
rex.bind(P .. "shift+7", "client.tab.close")

rex.bind(P .. "p", "client.tab.previous")
rex.bind(P .. "n", "client.tab.next")
rex.bind("shift+cmd+k", "client.tab.previous")
rex.bind("shift+cmd+j", "client.tab.next")

for i = 1, 9 do
	rex.bind(P .. i, "client.tab.goto", { index = i })
end

rex.bind(P .. "shift+,", "client.tab.move", { direction = "backward" })
rex.bind(P .. "shift+.", "client.tab.move", { direction = "forward" })

-- -----------------------------------------------------------------------------
-- Panes
-- -----------------------------------------------------------------------------

rex.bind(P .. "\\", "pane.split", { direction = "right" })
rex.bind(P .. "-", "pane.split", { direction = "down" })
rex.bind(P .. "f", "pane.new_floating")

-- ctrl+a x: pane_close/ (closes the tab too on its last pane)
rex.bind(P .. "o", "pane.close_others")
rex.bind(P .. "shift+1", "pane.move_to_new_tab")

rex.bind(P .. "z", "pane.zoom")
rex.bind(P .. "shift+=", "pane.balance")

for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
	rex.bind(P .. key, "pane.focus", { direction = direction })
end

rex.bind(P .. "tab", "pane.focus_next")
rex.bind(P .. "shift+tab", "pane.focus_previous")
rex.bind(P .. "w", "pane.go_to")

-- -----------------------------------------------------------------------------
-- Scrollback
-- -----------------------------------------------------------------------------

rex.bind("cmd+j", "client.scroll.pages", { count = 0.5 })
rex.bind("cmd+k", "client.scroll.pages", { count = -0.5 })

-- Rex's built-in copy mode. The Neovim one is ctrl+a [ (copy_mode/).
rex.bind("cmd+u", "pane.copy_mode.enter")

-- -----------------------------------------------------------------------------
-- Terminal keys
-- -----------------------------------------------------------------------------

-- Carried over from ~/.config/ghostty/config.
rex.bind("shift+enter", "pane.send_key", { key = "alt+enter" })
rex.bind("ctrl+`", "pane.send_key", { key = "f12" })
-- ctrl+shift+` sends f11, which fish turns into `fvim` + enter (config.fish)
rex.bind("ctrl+shift+`", "pane.send_key", { key = "f11" })

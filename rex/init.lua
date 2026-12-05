-- tmux (~/.tmux.conf), prefix ctrl+a
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })               -- :6  bind C-a send-prefix

rex.bind("ctrl+a>r", "client.config.reload")                                 -- :31 bind-key r source-file
rex.bind("ctrl+a>\\", "pane.split", { direction = "right" })                 -- :25 bind | split-window -h
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })                   -- :28 bind - split-window -v
rex.bind("ctrl+a>tab", "pane.focus_next")                                    -- :35 bind Tab select-pane -t :.+
rex.bind("ctrl+a>shift+tab", "pane.focus_previous")                          -- :36 bind BTab select-pane -t :.-
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })                   -- :39 bind h select-pane -L
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })                   -- :40 bind j select-pane -D
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })                     -- :41 bind k select-pane -U
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })                  -- :42 bind l select-pane -R
-- Move pane in any layout, re-splitting when needed (pane-move/init.lua)
require("pane-move")
rex.bind("ctrl+a>shift+h", "pane_move", { direction = "left" })
rex.bind("ctrl+a>shift+j", "pane_move", { direction = "down" })
rex.bind("ctrl+a>shift+k", "pane_move", { direction = "up" })
rex.bind("ctrl+a>shift+l", "pane_move", { direction = "right" })
rex.bind("ctrl+a>c", "client.tab.new")                                       -- :47 bind-key f new-window
rex.bind("ctrl+a>n", "client.tab.next")                                      -- tmux default: prefix n next-window
rex.bind("ctrl+a>p", "client.tab.previous")                                  -- tmux default: prefix p previous-window
for i = 1, 9 do                                                              -- tmux default: prefix 1-9 select-window
  rex.bind("ctrl+a>" .. i, "client.tab.goto", { index = i })
end
rex.bind("ctrl+a>,", "client.tab.rename")                                    -- tmux default: prefix , rename-window
rex.bind("ctrl+a>shift+,", "client.tab.move", { direction = "backward" })   -- move tab left
rex.bind("ctrl+a>shift+.", "client.tab.move", { direction = "forward" })    -- move tab right
rex.bind("ctrl+a>shift+4", "session.rename")                                 -- tmux default: prefix $ rename-session
rex.bind("ctrl+a>s", "session.switch")                                       -- tmux default: prefix s choose-session
rex.bind("ctrl+a>shift+c", "session.new")                                    -- new session (tmux has no default key)
rex.bind("ctrl+a>shift+9", "session.previous")                               -- tmux default: prefix ( previous session
rex.bind("ctrl+a>shift+0", "session.next")                                   -- tmux default: prefix ) next session
rex.bind("ctrl+a>b", "client.sidebar.toggle")                                -- show/hide the sidebar (like cmd+/)
rex.bind("ctrl+a>shift+;", "client.palette.toggle")                          -- tmux default: prefix : command prompt
rex.bind("ctrl+a>w", "pane.go_to")                                           -- tmux default: prefix w choose-tree
rex.bind("shift+cmd+j", "client.tab.next")                                  -- next tab
rex.bind("shift+cmd+k", "client.tab.previous")                              -- previous tab
rex.bind("cmd+j", "client.scroll.pages", { count = 0.5 })                -- scroll down half a page (was cmd+pagedown)
rex.bind("cmd+k", "client.scroll.pages", { count = -0.5 })               -- scroll up half a page (was cmd+pageup); replaces session picker, use ctrl+a s
rex.bind("ctrl+a>z", "pane.zoom")                                            -- tmux default: prefix z zoom pane
rex.bind("ctrl+a>shift+=", "pane.balance")                                   -- balance splits (tmux: prefix E select-layout -E)

-- Resize mode: ctrl+a e, then h/j/k/l (shift = big step), Esc/Enter to leave
rex.mode("resize", { exclusive = true })                                     -- unbound keys do nothing, nothing leaks into the shell
rex.bind("ctrl+a>e", "client.mode.enter", { name = "resize" })
for key, dir in pairs{ h = "left", j = "down", k = "up", l = "right" } do
  rex.bind("resize/" .. key, "pane.resize", { direction = dir })
  rex.bind("resize/shift+" .. key, "pane.resize", { direction = dir, amount = 15 })
end
rex.bind("resize/enter", "client.mode.exit")

rex.bind("ctrl+a>x", "pane.close")                                           -- tmux default: prefix x kill-pane
rex.bind("ctrl+a>o", "pane.close_others")                                    -- tmux: kill-pane -a (close all other panes)
rex.bind("ctrl+a>shift+1", "pane.move_to_new_tab")                           -- tmux default: prefix ! break-pane
rex.bind("ctrl+a>f", "pane.new_floating")                                    -- floating terminal over the layout
rex.bind("ctrl+a>shift+7", "client.tab.close")                               -- tmux default: prefix & kill-window

-- Rex defaults removed
-- splits (use ctrl+a \ and ctrl+a - instead)
rex.unbind("cmd+d")                                                          -- split right
rex.unbind("shift+cmd+d")                                                    -- split down
rex.unbind("shift+cmd+right")                                                -- split right
rex.unbind("shift+cmd+down")                                                 -- split down
rex.unbind("shift+cmd+left")                                                 -- split left
rex.unbind("shift+cmd+up")                                                   -- split up
rex.unbind("cmd+enter")                                                      -- split along the longer side
-- sidebar (use ctrl+a b instead)
rex.unbind("cmd+/")                                                          -- toggle sidebar
-- zoom (use ctrl+a z instead)
rex.unbind("shift+cmd+enter")                                                -- zoom pane
-- close pane (use ctrl+a x instead)
rex.unbind("cmd+w")                                                          -- close pane
-- close tab (use ctrl+a & instead)
rex.unbind("alt+cmd+w")                                                      -- close tab
-- move pane (use ctrl+a H/J/K/L instead)
rex.unbind("alt+shift+cmd+left")                                             -- move pane left
rex.unbind("alt+shift+cmd+right")                                            -- move pane right
rex.unbind("alt+shift+cmd+up")                                               -- move pane up
rex.unbind("alt+shift+cmd+down")                                             -- move pane down
-- next/previous tab (use ctrl+a n/p instead)
rex.unbind("ctrl+tab")                                                       -- next tab
rex.unbind("ctrl+shift+tab")                                                 -- previous tab
rex.unbind("shift+cmd+]")                                                    -- next tab
rex.unbind("shift+cmd+[")                                                    -- previous tab
-- page scroll (moved to cmd+j/k)
rex.unbind("cmd+pageup")                                                     -- scroll up a page
rex.unbind("cmd+pagedown")                                                   -- scroll down a page
-- new session (use ctrl+a C instead)
rex.unbind("cmd+n")                                                          -- new session
rex.unbind("alt+cmd+n")                                                      -- new session on host
-- move tab (use ctrl+a < and > instead)
rex.unbind("ctrl+shift+up")                                                  -- move tab left
rex.unbind("ctrl+shift+down")                                                -- move tab right

-- Herdr: cmd+u opens scroll mode (Rex copy mode: j/k, ctrl+u/ctrl+d)
rex.bind("cmd+u", "pane.copy_mode.enter")

-- Copy mode: pane history in Neovim with relative numbers (copy-mode/init.lua)
require("copy-mode")
rex.bind("ctrl+a>[", "copy_mode")

-- Lazygit in a zoomed split, in the pane's directory (lazygit/init.lua)
require("lazygit")
rex.bind("ctrl+a>g", "lazygit")                                              -- :53 bind g display-popup … lazygit
-- Ghostty (~/.config/ghostty/config)
rex.bind("shift+enter", "pane.send_key", { key = "alt+enter" })              -- :34 shift+enter=text:\x1b\r
rex.bind("ctrl+`", "pane.send_key", { key = "f12" })                         -- :33 ctrl+`=csi:24~

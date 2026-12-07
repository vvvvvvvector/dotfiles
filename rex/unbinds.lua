-- Rex default keymaps removed (replaced by bindings in keymaps.lua and modules)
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
-- move pane (use ctrl+a H/J/K/L instead, see pane_move/keymaps.lua)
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

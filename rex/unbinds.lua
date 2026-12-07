-- Rex defaults replaced by ctrl+a bindings.

-- -----------------------------------------------------------------------------
-- Panes
-- -----------------------------------------------------------------------------

-- Split: ctrl+a \ and ctrl+a -
rex.unbind("cmd+d")
rex.unbind("shift+cmd+d")
rex.unbind("shift+cmd+right")
rex.unbind("shift+cmd+down")
rex.unbind("shift+cmd+left")
rex.unbind("shift+cmd+up")
rex.unbind("cmd+enter")

-- Move: ctrl+a H/J/K/L
rex.unbind("alt+shift+cmd+left")
rex.unbind("alt+shift+cmd+right")
rex.unbind("alt+shift+cmd+up")
rex.unbind("alt+shift+cmd+down")

-- Zoom: ctrl+a z
rex.unbind("shift+cmd+enter")

-- Close: ctrl+a x
rex.unbind("cmd+w")

-- -----------------------------------------------------------------------------
-- Tabs
-- -----------------------------------------------------------------------------

-- Next/previous: ctrl+a n/p
rex.unbind("ctrl+tab")
rex.unbind("ctrl+shift+tab")
rex.unbind("shift+cmd+]")
rex.unbind("shift+cmd+[")

-- Move: ctrl+a < and >
rex.unbind("ctrl+shift+up")
rex.unbind("ctrl+shift+down")

-- Close: ctrl+a &
rex.unbind("alt+cmd+w")

-- -----------------------------------------------------------------------------
-- App, sessions, scrollback
-- -----------------------------------------------------------------------------

-- Sidebar: ctrl+a b
rex.unbind("cmd+/")

-- New session: ctrl+a C
rex.unbind("cmd+n")
rex.unbind("alt+cmd+n")

-- Page scroll: cmd+j/k (half pages)
rex.unbind("cmd+pageup")
rex.unbind("cmd+pagedown")

-- Resize mode: ctrl+a e, then h/j/k/l (shift for a bigger step).
-- Exclusive, so unbound keys don't leak into the shell. Escape or enter leaves.

rex.mode("resize", { exclusive = true })

rex.bind(require("leader").prefix .. "e", "client.mode.enter", { name = "resize" })

for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
	rex.bind("resize/" .. key, "pane.resize", { direction = direction })
	rex.bind("resize/shift+" .. key, "pane.resize", { direction = direction, amount = 15 })
end

rex.bind("resize/enter", "client.mode.exit")

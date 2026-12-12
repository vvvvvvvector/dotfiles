local P = require("leader").prefix

for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
	rex.bind(P .. "shift+" .. key, "pane_move", { direction = direction })
end

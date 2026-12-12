-- Close pane, and its tab with it when it's the last pane.
-- Rex's pane.close leaves the empty tab behind, so count the tab's panes first.

-- The window (tab) holding block_id, and how many panes it has.
local function find(view, block_id)
	for _, win in ipairs(view.windows or {}) do
		local count, found = 0, false
		for _, layer in ipairs(win.layers or {}) do
			for _, block in ipairs(layer.blocks or {}) do
				count = count + 1
				if block.block_id == block_id then
					found = true
				end
			end
		end
		if found then
			return win, count
		end
	end
end

rex.action({
	name = "pane_close",
	title = "Close Pane (and Tab if Last)",
	run = function(ctx)
		local view, err = rex.call("session.view", { session_id = ctx.session_id })
		if err ~= nil then
			error(err, 0)
		end
		local win, count = find(view, ctx.block_id)
		if win and count <= 1 then
			rex.client.queue("client.tab.close", {})
		else
			rex.client.queue("pane.close", {})
		end
	end,
})

require("pane_close.keymaps")

-- Lazygit in the focused pane's directory, in a zoomed split over the pane.
-- Quitting lazygit closes it.

local function cwd_of(block_id)
	local res = rex.block.call("com.superlogical.terminal", "pwd", { block_id = block_id })
	if not (res and res.pwd) then
		return nil
	end
	-- file://host/path -> /path
	local path = res.pwd:gsub("^file://[^/]*", ""):gsub("%%(%x%x)", function(h)
		return string.char(tonumber(h, 16))
	end)
	return path
end

rex.action({
	name = "lazygit",
	title = "Lazygit",
	run = function(ctx)
		local _, err = rex.session.new_split({
			session_id = ctx.session_id,
			anchor_id = ctx.block_id,
			direction = "horizontal",
			side = "after",
			focus = true,
			layout = rex.layout.block({
				flavor = "com.superlogical.terminal.shell",
				-- non-interactive fish: conf.d/00-env.fish sets PATH, the interactive setup is skipped.
				-- starts right away; Rex gives the pane its real size ~0.4s later, so lazygit
				-- briefly draws at 24x80 and then resizes
				options = { command = { "/opt/homebrew/bin/fish", "-c", "exec lazygit" }, cwd = cwd_of(ctx.block_id) },
			}),
		})
		if err ~= nil then
			error(err, 0)
		end
		rex.client.queue("pane.zoom", {})
	end,
})

require("lazygit.keymaps")

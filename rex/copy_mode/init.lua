-- Copy mode in Neovim: the focused pane's history, read-only, in a zoomed split.
-- History is captured before splitting so it keeps the pane's full width.
-- q or any yank closes it; see nvim.lua.

local REX = "/Users/vvvvvec1or/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS/rex"
local NVIM_CONFIG = os.getenv("HOME") .. "/.config/rex/copy_mode/nvim.lua"
local NVIM_SCRIPT = [[
trap 'rm -f "$1"' EXIT HUP TERM
nvim -R -n "$1" -c "luafile $2"
]]

rex.action({
	name = "copy_mode",
	title = "Copy Mode (Neovim)",
	run = function(ctx)
		local file = "/tmp/rex-copy-mode-" .. ctx.block_id:gsub("[^%w%-]", "_")
		local _, err = rex.exec({
			"/bin/sh",
			"-c",
			'"$0" capture -b "$1" --trim > "$2"',
			REX,
			ctx.block_id,
			file,
		})
		if err ~= nil then
			error(err, 0)
		end

		local _, err2 = rex.session.new_split({
			session_id = ctx.session_id,
			anchor_id = ctx.block_id,
			direction = "horizontal",
			side = "after",
			focus = true,
			layout = rex.layout.block({
				flavor = "com.superlogical.terminal.shell",
				-- fish sets up PATH (for nvim), then hands the POSIX script to sh:
				-- sh -c NVIM_SCRIPT copy-mode file NVIM_CONFIG  ->  $0=copy-mode $1=file $2=config
				-- starts right away; Rex gives the pane its real size ~0.4s later, so nvim
				-- briefly draws at 24x80 and then resizes
				options = {
					command = {
						"/opt/homebrew/bin/fish",
						"-c",
						"exec /bin/sh -c $argv",
						NVIM_SCRIPT,
						"copy-mode",
						file,
						NVIM_CONFIG,
					},
				},
			}),
		})
		if err2 ~= nil then
			error(err2, 0)
		end
		rex.client.queue("pane.zoom", {})
	end,
})

require("copy_mode.keymaps")

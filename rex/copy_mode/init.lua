-- Copy mode in Neovim, after Herdr's scroll-mode mod (its `v`).
-- Defines the action "copy_mode": the focused pane's history, read-only in
-- Neovim with your own config plus nvim.lua next to this file, in a zoomed
-- split over the pane. The history is saved before the split, so it keeps the
-- pane's full width. Closes on q or after any yank (which copies to the clipboard).

local REX = "/Users/vvvvvec1or/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS/rex"
local NVIM_CONFIG = os.getenv("HOME") .. "/.config/rex/copy_mode/nvim.lua"
local NVIM_SCRIPT = [[
trap 'rm -f "$1"' EXIT HUP TERM
nvim -R -n "$1" -c "luafile $2"
]]

rex.action{
  name = "copy_mode",
  title = "Copy Mode (Neovim)",
  run = function(ctx, args)
    local file = "/tmp/rex-copy-mode-" .. ctx.block_id:gsub("[^%w%-]", "_")
    local _, err = rex.exec{ "/bin/sh", "-c", '"$0" capture -b "$1" --trim > "$2"',
      REX, ctx.block_id, file }
    if err ~= nil then error(err, 0) end
    local _, err2 = rex.session.new_split{
      session_id = ctx.session_id,
      anchor_id = ctx.block_id,
      direction = "horizontal",
      side = "after",
      focus = true,
      layout = rex.layout.block{
        flavor = "com.superlogical.terminal.shell",
        options = { command = { "/bin/zsh", "-lic", NVIM_SCRIPT, "copy-mode", file, NVIM_CONFIG } },
      },
    }
    if err2 ~= nil then error(err2, 0) end
    rex.client.queue("pane.zoom", {})
  end,
}

require("copy_mode.keymaps")

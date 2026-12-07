-- Lazygit, like tmux's `prefix g` popup.
-- Defines the action "lazygit": lazygit in the focused pane's directory, in a
-- zoomed split over the pane (like copy-mode). Quitting lazygit closes it.

local function cwd_of(block_id)
  local res = rex.block.call("com.superlogical.terminal", "pwd", { block_id = block_id })
  if not (res and res.pwd) then return nil end
  -- file://host/path → /path
  local path = res.pwd:gsub("^file://[^/]*", ""):gsub("%%(%x%x)", function(h)
    return string.char(tonumber(h, 16))
  end)
  return path
end

rex.action{
  name = "lazygit",
  title = "Lazygit",
  run = function(ctx, args)
    local _, err = rex.session.new_split{
      session_id = ctx.session_id,
      anchor_id = ctx.block_id,
      direction = "horizontal",
      side = "after",
      focus = true,
      layout = rex.layout.block{
        flavor = "com.superlogical.terminal.shell",
        options = { command = { "/bin/zsh", "-lic", "lazygit" }, cwd = cwd_of(ctx.block_id) },
      },
    }
    if err ~= nil then error(err, 0) end
    rex.client.queue("pane.zoom", {})
  end,
}

require("lazygit.keymaps")

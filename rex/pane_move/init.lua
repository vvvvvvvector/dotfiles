-- Move pane, tmux-style, in any layout.
-- Defines the action "pane_move" { direction = left|right|up|down }:
--   * a pane in that direction: swap with it (Rex's pane.move);
--   * none (e.g. moving down while panes are side by side): re-split, putting
--     this pane below/above/left/right of its nearest neighbour, so the layout
--     changes orientation.

local EPS = 1e-6

local function collect(node, out)
  if node.block_id then
    out[#out + 1] = { id = node.block_id, x = node.rect[1], y = node.rect[2], w = node.rect[3], h = node.rect[4] }
  elseif node.split then
    collect(node.split.before, out)
    collect(node.split.after, out)
  end
  return out
end

-- The blocks of the tiled layer that holds block_id, and that block.
local function find(view, block_id)
  for _, win in ipairs(view.windows or {}) do
    for _, layer in ipairs(win.layers or {}) do
      if layer.kind == "tiled" and layer.layout then
        local blocks = collect(layer.layout, {})
        for _, b in ipairs(blocks) do
          if b.id == block_id then return b, blocks end
        end
      end
    end
  end
end

local function overlap_x(a, b) return b.x < a.x + a.w - EPS and b.x + b.w > a.x + EPS end
local function overlap_y(a, b) return b.y < a.y + a.h - EPS and b.y + b.h > a.y + EPS end

-- Is o in direction dir of m (touching side, overlapping span)?
local function beside(m, o, dir)
  if dir == "down" then return o.y >= m.y + m.h - EPS and overlap_x(m, o) end
  if dir == "up" then return o.y + o.h <= m.y + EPS and overlap_x(m, o) end
  if dir == "right" then return o.x >= m.x + m.w - EPS and overlap_y(m, o) end
  if dir == "left" then return o.x + o.w <= m.x + EPS and overlap_y(m, o) end
end

local function distance(a, b)
  local dx = (a.x + a.w / 2) - (b.x + b.w / 2)
  local dy = (a.y + a.h / 2) - (b.y + b.h / 2)
  return dx * dx + dy * dy
end

rex.action{
  name = "pane_move",
  title = "Move Pane (any layout)",
  args = { direction = "string" },
  run = function(ctx, args)
    local dir = args.direction
    local view, err = rex.call("session.view", { session_id = ctx.session_id })
    if err ~= nil then error(err, 0) end
    local me, blocks = find(view, ctx.block_id)
    if not me or #blocks < 2 then return end

    for _, o in ipairs(blocks) do
      if o.id ~= me.id and beside(me, o, dir) then
        rex.client.queue("pane.move", { direction = dir })
        return
      end
    end

    -- Nothing that way: re-split beside the nearest pane.
    local anchor
    for _, o in ipairs(blocks) do
      if o.id ~= me.id and (not anchor or distance(me, o) < distance(me, anchor)) then anchor = o end
    end
    local vertical = dir == "up" or dir == "down"
    local _, err2 = rex.call("session.move_block", {
      session_id = ctx.session_id,
      block_id = me.id,
      anchor_block_id = anchor.id,
      direction = vertical and "vertical" or "horizontal",
      side = (dir == "down" or dir == "right") and "after" or "before",
    })
    if err2 ~= nil then error(err2, 0) end
  end,
}

require("pane_move.keymaps")

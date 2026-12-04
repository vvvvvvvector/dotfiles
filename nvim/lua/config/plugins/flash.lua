return {
  "folke/flash.nvim",

  event = "VeryLazy",

  ---@type Flash.Config
  opts = {
    modes = {
      search = {
        enabled = true,
      },
      char = {
        jump_labels = true,
      },
    },
  },
  -- n - normal mode
  -- o - operator pending mode
  -- x - visual mode
  -- c - command line mode
  keys = {
    { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end,              desc = "Flash" },
    { "r", mode = "o",               function() require("flash").remote() end,            desc = "Remote Flash" },
    { "R", mode = { "o", "x" },      function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
    {
      "<c-s>",
      mode = "c",
      function()
        local enabled = require("flash").toggle()
        local msg = "Flash search " .. (enabled and "enabled" or "disabled")
        local ok, fidget = pcall(require, "fidget")
        if ok then
          fidget.notify(msg, vim.log.levels.INFO, { annote = "flash", key = "flash_toggle" })
          -- fidget renders on a 100ms timer, and nvim doesn't repaint floats while in the
          -- cmdline, so wait for fidget's next render tick and then force a redraw
          vim.defer_fn(function() vim.cmd.redraw() end, 150)
        else
          vim.notify(msg, vim.log.levels.INFO)
        end
      end,
      desc = "Toggle Flash Search",
    },
  },
}

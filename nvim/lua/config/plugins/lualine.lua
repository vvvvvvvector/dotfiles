return {
  "nvim-lualine/lualine.nvim",

  config = function()
    require("lualine").setup({
      options = {
        icons_enabled = true,
        theme = "auto",
        component_separators = { left = "", right = "" },
        section_separators = { left = "\u{e0bc}", right = "\u{e0ba}" },
        disabled_filetypes = {
          statusline = {},
          winbar = {},
        },
        ignore_focus = {},
        always_divide_middle = true,
        always_show_tabline = true,
        globalstatus = false,
        refresh = {
          statusline = 1000,
          tabline = 1000,
          winbar = 1000,
        },
      },
      sections = {
        lualine_a = {
          {
            "mode",
            fmt = function(str)
              return str:sub(1, 1)
            end,
          },
        },
        lualine_b = { { "branch", icon = "󰘬" }, "diff", { "diagnostics", symbols = {} } },
        lualine_c = { { "filename", path = 0 } },
        lualine_x = {
          {
            function()
              for _, win in ipairs(vim.fn.getwininfo()) do
                if win.quickfix == 1 then
                  local qf = vim.fn.getqflist({ idx = 0, size = true })
                  return string.format("QF:%d/%d", qf.idx, qf.size)
                end
              end
              return ""
            end,
          },
          "searchcount", "encoding", { "filetype", colored = false } },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { "filename" },
        lualine_x = { "location" },
        lualine_y = {},
        lualine_z = {},
      },
      tabline = {},
      winbar = {},
      inactive_winbar = {},
      extensions = {},
    })
  end,
}

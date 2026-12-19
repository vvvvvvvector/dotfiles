require("config")

vim.cmd("language en_US")

vim.g.netrw_banner = 0

vim.api.nvim_set_hl(0, "TabLineSel", { fg = "#AEADD1", bg = "#141415", bold = true })
vim.api.nvim_set_hl(0, "TabLine", { fg = "#A1A1A1", bg = "#141415", })
vim.api.nvim_set_hl(0, "TabLineFill", { bg = "#141415" })

vim.api.nvim_set_hl(0, "HighlightYank", { fg = "white", bg = "#6366f1", bold = true })
vim.api.nvim_set_hl(0, "HighlightPut", { fg = "white", bg = "#10b981", bold = true })

vim.api.nvim_set_hl(0, "Search", { fg = "#cdcdcd", bg = "#45456a" })
vim.api.nvim_set_hl(0, "CurSearch", { fg = "#141415", bg = "#aeaed1", bold = true })
vim.api.nvim_set_hl(0, "IncSearch", { link = "CurSearch" })

vim.api.nvim_set_hl(0, "MCursor", { fg = "#141415", bg = "#e8b589", bold = true })
vim.api.nvim_set_hl(0, "MCursorVisual", { fg = "#cdcdcd", bg = "#5a4636" })

vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
  callback = function(event)
    local higroup = event.event == "TextPutPost" and "HighlightPut" or "HighlightYank"
    vim.hl.hl_op({ higroup = higroup, timeout = 450 })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    vim.opt.formatoptions:remove("o")
  end,
})

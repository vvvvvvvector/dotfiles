-- Copy mode on top of your own Neovim config (numbers, clipboard etc. come from it).
-- Only what's specific to viewing pane history: read-only, q closes,
-- any yank closes (your clipboard=unnamedplus already copied it), start at the bottom.
vim.bo.modifiable = false

vim.keymap.set("n", "q", "<cmd>qa!<cr>", { buffer = true, nowait = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  buffer = 0,
  callback = function()
    vim.schedule(function() vim.cmd("qa!") end)
  end,
})

vim.cmd("normal! Gzb")

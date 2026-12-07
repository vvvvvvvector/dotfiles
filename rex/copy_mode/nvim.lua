-- Loaded on top of your own Neovim config. Read-only, q quits, any yank quits
-- (clipboard=unnamedplus has already copied it), starts at the bottom.

vim.bo.modifiable = false

vim.keymap.set("n", "q", "<cmd>qa!<cr>", { buffer = true, nowait = true })

vim.api.nvim_create_autocmd("TextYankPost", {
	buffer = 0,
	callback = function()
		vim.schedule(function()
			vim.cmd("qa!")
		end)
	end,
})

vim.cmd("normal! Gzb")

return {
  {
    "williamboman/mason.nvim",

    config = function()
      require("mason").setup()
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",

    dependencies = { "williamboman/mason.nvim" },

    config = function()
      -- mason-lspconfig v2 enables every installed server automatically (automatic_enable = true)
      require("mason-lspconfig").setup({
        ensure_installed = { "vtsls", "tailwindcss", "prismals", "jsonls", "fish_lsp" },
      })
    end,
  },
}

return {
  {
    "nvim-treesitter/nvim-treesitter",

    branch = "main",

    lazy = false, -- main branch does not support lazy-loading

    -- lazy.nvim runs this after nvim-treesitter is installed/updated (:Lazy update), not on every startup.
    -- :TSUpdate rebuilds parsers (.so files) so they match the versions the new plugin code expects.
    -- Run it manually if you see "Query error" / "invalid node type".
    build = ":TSUpdate",

    config = function()
      -- Installs asynchronously; no-op for parsers that are already installed.
      -- Requires `tree-sitter-cli` (brew install tree-sitter-cli) and a C compiler.
      require("nvim-treesitter").install({
        "bash",
        "c",
        "css",
        "dockerfile",
        "git_config",
        "gitignore",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "prisma",
        "query",
        "sql",
        "superhtml",
        "toml",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "yaml",
      })

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("config_treesitter", { clear = true }),
        callback = function(event)
          local lang = vim.treesitter.language.get_lang(event.match)

          if not lang or not vim.treesitter.language.add(lang) then
            return -- no parser installed for this filetype
          end

          pcall(vim.treesitter.start, event.buf, lang)
        end,
      })
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter-context",

    dependencies = { "nvim-treesitter/nvim-treesitter" },

    config = function()
      require("treesitter-context").setup({
        enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
        multiwindow = false, -- Enable multiwindow support.
        max_lines = 4, -- How many lines the window should span. Values <= 0 mean no limit.
        min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
        line_numbers = true,
        multiline_threshold = 1, -- Maximum number of lines to show for a single context
        trim_scope = "outer", -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
        mode = "cursor", -- Line used to calculate context. Choices: 'cursor', 'topline'
        -- Separator between context and content. Should be a single character string, like '-'.
        -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
        separator = nil,
        zindex = 20, -- The Z-index of the context window
        on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
      })
    end,
  },
}

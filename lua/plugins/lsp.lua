return {
  {
    "mason-org/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig" 
    },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "clangd",
          "glsl_analyzer",
          "basedpyright",
          "ruff",
        },
      })

      -- New Neovim 0.11+ API: configure servers with vim.lsp.config,
      -- then turn them on with vim.lsp.enable.
      -- nvim-lspconfig still ships the default per-server settings,
      -- so passing {} is enough to use its defaults.
      vim.lsp.config("clangd", {})
      vim.lsp.config("glsl_analyzer", {})
      vim.lsp.config("basedpyright", {
        settings = {
          basedpyright = {
            analysis = { typeCheckingMode = "standard" },
          },
        },
      })
      vim.lsp.config("ruff", {})

      vim.lsp.enable({ "clangd", "glsl_analyzer", "basedpyright", "ruff" })

      -- Keymaps only apply once an LSP client actually attaches to a buffer
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local opts = { buffer = args.buf }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, opts)
        end,
      })
    end,
  },
}

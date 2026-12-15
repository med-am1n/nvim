return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "bash",
        "lua",
        "vim",
        "yaml",
        "json",
        "c",
        "cpp",
      },

      highlight = {
        enable = true,
      },
    },
  },
}

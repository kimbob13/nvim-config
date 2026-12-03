return {
  "folke/which-key.nvim",
  event = { "BufReadPre", "BufNewFile", "BufWritePre" },
  cmd = "WhichKey",
  opts = {
    spec = {
      { "<leader>f", group = "telescope" },
      { "<leader>g", group = "git" },
      { "<leader>l", group = "lsp" },
      { "<leader>m", group = "session manager" },
    },
  },
}

return {
  "RRethy/vim-illuminate",
  event = { "BufReadPre", "BufNewFile", "BufWritePre" },
  opts = {
    providers = {
      "lsp",
      "treesitter",
      "regex",
    },
  },
  config = function(_, opts)
    require("illuminate").configure(opts)
  end,
}

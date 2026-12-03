return {
  url = "https://codeberg.org/andyg/leap.nvim",
  dependencies = { "tpope/vim-repeat", keys = { "." } },
  event = { "BufReadPre", "BufNewFile", "BufWritePre" },
}

return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile", "BufWritePre" },
  config = function()
    require("gitsigns").setup()
  end,
}

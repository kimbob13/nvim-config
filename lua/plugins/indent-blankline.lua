return {
  "lukas-reineke/indent-blankline.nvim",
  event = { "BufReadPre", "BufNewFile", "BufWritePre" },
  main = "ibl",
  config = function()
    require("config.indent-blankline")
  end,
}

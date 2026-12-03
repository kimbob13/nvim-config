return {
  {
    "echasnovski/mini.indentscope",
    version = false,
    event = { "BufReadPre", "BufNewFile", "BufWritePre" },
    config = function()
      require("mini.indentscope").setup()
    end,
  }
}

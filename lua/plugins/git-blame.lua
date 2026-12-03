return {
  "f-person/git-blame.nvim",
  event = { "BufReadPre", "BufNewFile", "BufWritePre" },
  config = function()
    require("gitblame").setup({
      enabled = false,
      highlight_group = "Question",
    })
  end,
}

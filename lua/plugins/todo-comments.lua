return {
  "folke/todo-comments.nvim",
  event = { "BufReadPre", "BufNewFile", "BufWritePre" },
  cmd = { "TodoQuickFix", "TodoLocList", "TodoTelescope", "TodoFzfLua", "TodoTrouble" },
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {},
  config = function(_, opts)
    require("todo-comments").setup(opts)
  end,
}

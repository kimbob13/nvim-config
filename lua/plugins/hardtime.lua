return {
  "m4xshen/hardtime.nvim",
  event = { "BufReadPre", "BufNewFile", "BufWritePre" },
  cmd = "Hardtime",
  dependencies = { "MunifTanjim/nui.nvim" },
  opts = {
    max_count = 10,
    disable_mouse = false,
    disabled_keys = {
      ["<Up>"] = false,
      ["<Down>"] = false,
      ["<Left>"] = false,
      ["<Right>"] = false,
    },
  },
}

return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  tag = "v0.2.1",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope-live-grep-args.nvim",
  },
  opts = {
    extensions = {
      live_grep_args = {
        auto_quoting = true,
      }
    }
  },
  config = function(_, opts)
    local telescope = require("telescope")
    telescope.setup(opts)
    telescope.load_extension("live_grep_args")
  end,
}

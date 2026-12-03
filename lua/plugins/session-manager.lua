return {
  "Shatur/neovim-session-manager",
  cmd = "SessionManager",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = function()
    return {
      autoload_mode = require("session_manager.config").AutoloadMode.Disabled,
      autosave_last_session = false,
    }
  end,
  config = function(_, opts)
    require("session_manager").setup(opts)
  end,
}

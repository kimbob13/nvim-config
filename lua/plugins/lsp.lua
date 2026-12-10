local mason = {
  "mason-org/mason.nvim",
  cmd = { "Mason", "MasonInstall", "MasonUninstall", "MasonUninstallAll", "MasonUpdate", "MasonLog" },
  opts = {},
}

local lspconfig = {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile", "BufWritePre" },
  dependencies = {
    "mason.nvim",
    {
      "hasansujon786/nvim-navbuddy",
      dependencies = {
        {
          "SmiteshP/nvim-navic",
          opts = { lsp = { auto_attach = true } },
        },
        "MunifTanjim/nui.nvim",
      },
      opts = { lsp = { auto_attach = true } },
    },
  },
  config = function()
    require("config.lsp")
    require("config.formatter")
  end,
}

return {
  mason,
  lspconfig,
}

local mason = {
  "mason-org/mason.nvim",
  opts = {},
}

local lspconfig = {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile", "BufWritePre" },
  dependencies = {
    {
      "hasansujon786/nvim-navbuddy",
      dependencies = {
        "SmiteshP/nvim-navic",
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

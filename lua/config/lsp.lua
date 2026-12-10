-----------------------------------------------------------
---- lsp config
-----------------------------------------------------------
local lua_workspace_library = { vim.env.VIMRUNTIME, "${3rd}/luv/library" }
local plugins = require("lazy.core.config").plugins
for _, name in ipairs({ "blink.cmp", "oil.nvim" }) do
  local plugin = plugins[name]
  if plugin then
    lua_workspace_library[#lua_workspace_library + 1] = vim.fs.joinpath(plugin.dir, "lua")
  end
end

local lsp_config = {
  clangd = {
    cmd = { "clangd", "--header-insertion=never" },
  },
  pylsp = {
    settings = {
      pylsp = {
        plugins = {
          pycodestyle = {
            ignore = {
              "W391", -- blank line at end of file
              "W503", -- line break before binary operator
              "E203", -- whitespace before :
              "E221", -- multiple spaces before operator
            },
            maxLineLength = 120
          }
        }
      }
    },
  },
  lua_ls = {
    settings = {
      Lua = {
        runtime = {
          version = "LuaJIT",
          path = {
            "lua/?.lua",
            "lua/?/init.lua",
          },
        },
        diagnostics = {
          globals = { "vim" },
        },
        workspace = {
          checkThirdParty = false,
          library = lua_workspace_library,
        },
      },
    },
  },
  rust_analyzer = {
    settings = {
      ["rust-analyzer"] = {
        diagnostics = {
          enable = false,
        },
        -- cargo = {
        --   target = "riscv32i-unknown-none-elf",
        -- },
        -- checkOnSave = {
        --   allTargets = false,
        -- },
      },
    },
  },
  ts_ls = {},
  vue_ls = {},
  eslint = {},
  solargraph = {},
  jsonls = {},
  yamlls = {},
  dockerls = {},
}

-- Turn off LSP log
vim.lsp.log.set_level("off")

for server_name, server_opts in pairs(lsp_config) do
  vim.lsp.config(server_name, server_opts)
end

-----------------------------------------------------------
---- lsp config keymap
-----------------------------------------------------------
-- Global mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
vim.keymap.set("n", "<space>e", vim.diagnostic.open_float)
vim.keymap.set(
  "n",
  "[d", -- goto previous diagnostic
  function()
    vim.diagnostic.jump({ count = -1, float = true })
  end
)
vim.keymap.set(
  "n",
  "]d", -- goto next diagnostic
  function()
    vim.diagnostic.jump({ count = 1, float = true })
  end
)
vim.keymap.set("n", "<space>q", vim.diagnostic.setloclist)

local lsp_group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true })

vim.api.nvim_create_autocmd("WinLeave", {
  group = lsp_group,
  callback = function()
    local win = vim.api.nvim_get_current_win()
    if vim.w[win].lsp_source_preview then
      vim.schedule(function()
        if vim.api.nvim_win_is_valid(win) and vim.api.nvim_get_current_win() ~= win then
          vim.api.nvim_win_hide(win)
        end
      end)
    end
  end,
})

local function preview_location(request)
  local win = vim.api.nvim_get_current_win()
  local buf = vim.api.nvim_get_current_buf()
  local cursor = vim.api.nvim_win_get_cursor(win)

  local function at_source()
    return vim.api.nvim_get_current_win() == win
      and vim.api.nvim_win_get_buf(win) == buf
      and vim.deep_equal(vim.api.nvim_win_get_cursor(win), cursor)
  end

  local function open(item)
    if not item or not at_source() then
      return
    end

    local target = (item.bufnr and item.bufnr > 0) and item.bufnr or vim.fn.bufadd(item.filename)
    vim.fn.bufload(target)
    local width = math.max(1, math.min(100, vim.api.nvim_win_get_width(win) - 2))
    local opts = vim.lsp.util.make_floating_popup_options(width, 16, {
      border = "rounded",
      title = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(target), ":~:."),
    })
    opts.height = math.max(1, opts.height)
    local preview = vim.api.nvim_open_win(target, true, opts)
    vim.wo[preview].foldenable = false
    local line_count = vim.api.nvim_buf_line_count(target)
    local lnum = math.max(1, math.min(item.lnum or 1, line_count))
    local col = math.max(0, (item.col or 1) - 1)
    vim.api.nvim_win_set_cursor(preview, { lnum, col })
    vim.api.nvim_win_call(preview, function()
      vim.cmd.normal({ "zt", bang = true })
    end)
    vim.w[preview].lsp_source_preview = true
  end

  request({
    on_list = function(list)
      if not at_source() then
        return
      end

      if not list or not list.items or #list.items == 0 then
        return
      end

      if #list.items == 1 then
        open(list.items[1])
      else
        vim.ui.select(list.items, {
          prompt = "Preview LSP location",
          format_item = function(item)
            local path = vim.fn.fnamemodify(item.filename, ":~:.")
            return string.format("%s:%d: %s", path, item.lnum, vim.trim(item.text or ""))
          end,
        }, open)
      end
    end,
  })
end

-- Use LspAttach autocommand to only map the following keys
-- after the language server attaches to the current buffer
local buffer_key = vim.fn.has("nvim-0.13") == 1 and "buf" or "buffer"
vim.api.nvim_create_autocmd("LspAttach", {
  group = lsp_group,
  callback = function(ev)
    -- Buffer local mappings.
    -- See `:help vim.lsp.*` for documentation on any of the below functions
    local opts = { [buffer_key] = ev.buf }
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
    vim.keymap.set("n", "<leader>df", function()
      preview_location(vim.lsp.buf.definition)
    end, { [buffer_key] = ev.buf, desc = "Preview LSP definition" })
    vim.keymap.set("n", "gpi", function()
      preview_location(vim.lsp.buf.implementation)
    end, { [buffer_key] = ev.buf, desc = "Preview LSP implementation" })
    vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
    vim.keymap.set("n", "<space>wa", vim.lsp.buf.add_workspace_folder, opts)
    vim.keymap.set("n", "<space>wr", vim.lsp.buf.remove_workspace_folder, opts)
    vim.keymap.set("n", "<space>wl", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, opts)
    vim.keymap.set("n", "<space>D", vim.lsp.buf.type_definition, opts)
    vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action, opts)
    -- vim.keymap.set("n", "gr", vim.lsp.buf.references, opts) -- move to telescope
    vim.keymap.set("n", "<space>f", function()
      vim.lsp.buf.format { async = true }
    end, opts)
  end,
})

-- lsp diagnostic config
vim.diagnostic.config({ virtual_lines = { current_line = true } })

vim.lsp.enable(vim.tbl_keys(lsp_config))

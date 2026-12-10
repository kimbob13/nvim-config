-----------------------------------------------------------
---- set options
-----------------------------------------------------------
local set = vim.o

-- Tab size
set.expandtab = true
set.tabstop = 4
set.softtabstop = 4
set.shiftwidth = 4
set.smartindent = true

set.mouse = "a"
set.inccommand = ""
-- popup comes from copilot-chat
vim.opt.completeopt = { "menu", "menuone", "noselect", "popup" }
vim.opt.fileformats = { "unix", "dos" }

set.number = true
set.relativenumber = true
set.cursorline = true
set.signcolumn = "yes:1"
set.title = true
set.termguicolors = true
set.laststatus = 3

set.swapfile = false
set.backup = false
set.writebackup = false
set.updatetime = 200
set.timeout = true
set.timeoutlen = 300

-- set.clipboard = "unnamedplus"
set.grepprg = "rg --vimgrep"
set.grepformat = "%f:%l:%c:%m"

set.splitbelow = true
set.splitright = true

vim.keymap.set("t", "<ESC>", [[<C-\><C-n>]], { noremap = true })
vim.api.nvim_create_autocmd("FocusGained", {
  pattern = "*",
  command = "checktime",
})

-----------------------------------------------------------
---- lazy.nvim
-----------------------------------------------------------
-- Pinned plugins still use the old name for vim.nonnil.
if vim.nonnil and vim.F then
  vim.F.if_nil = vim.nonnil
end

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",     -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = "\\"
local opts = {
  install = {
    colorscheme = { "monokai-pro" },
  },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "matchit",
        -- "matchparen",
        -- "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
        -- "rplugin",
        "editorconfig",
      },
    },
  },
}
require("lazy").setup("plugins", opts)
require("config.keymaps")

vim.cmd [[colorscheme tokyonight]]

-----------------------------------------------------------
---- custom indentation
-----------------------------------------------------------
local space2_fts = { "lua", "javascript", "typescript" }
local tab8_fts = { "make" }

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "*" },
  callback = function(args)
    local ft = vim.bo[args.buf].filetype
    for _, space2_ft in pairs(space2_fts) do
      if ft == space2_ft then
        vim.bo[args.buf].tabstop = 2
        vim.bo[args.buf].softtabstop = 2
        vim.bo[args.buf].shiftwidth = 2
        return
      end
    end

    for _, tab8_ft in pairs(tab8_fts) do
      if ft == tab8_ft then
        vim.bo[args.buf].expandtab = false
        vim.bo[args.buf].tabstop = 8
        vim.bo[args.buf].softtabstop = 8
        vim.bo[args.buf].shiftwidth = 8
        return
      end
    end
  end
})

-----------------------------------------------------------
---- neovide specific config
-----------------------------------------------------------
local font_size = "12"
if vim.uv.os_uname().sysname == "Darwin" then
  font_size = "14"
end

vim.o.guifont = "CaskaydiaCove Nerd Font Mono:h" .. font_size

-- copy paste with shift-insert
vim.api.nvim_set_keymap('i', '<S-Insert>', '<C-r><C-o>+', { noremap = true, silent = true})

-- copy paste on macOS
vim.api.nvim_set_keymap('i', '<D-v>', '<C-r><C-o>+', { noremap = true, silent = true})

if vim.g.neovide then
  vim.g.neovide_scale_factor = 1.0
  vim.g.neovide_scroll_animation_length = 0.3
  vim.g.neovide_refresh_rate = 60
  vim.g.neovide_remember_window_size = false

  vim.g.neovide_cursor_antialiasing = true
  vim.g.neovide_cursor_vfx_mode = "pixiedust"
  vim.g.neovide_cursor_vfx_opacity = 500.0
  vim.g.neovide_cursor_vfx_particle_density = 30
end

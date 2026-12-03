local function map(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { desc = desc })
end

map("<leader>ff", "<cmd>Telescope find_files<cr>", "Find Files")
map("<leader>fg", "<cmd>Telescope grep_string<cr>", "Grep String")
map("<leader>fb", "<cmd>Telescope buffers<cr>", "Find Buffers")
map("<leader>fh", "<cmd>Telescope help_tags<cr>", "Help Tags")
map("<leader>/", function()
  require("telescope").extensions.live_grep_args.live_grep_args()
end, "Live Grep")

map("<leader>gc", "<cmd>Telescope git_commits<cr>", "Git Commits")
map("<leader>gb", "<cmd>Telescope git_branches<cr>", "Git Branches")
map("<leader>gs", "<cmd>Telescope git_status<cr>", "Git Status")
map("<leader>gt", "<cmd>Telescope git_stash<cr>", "Git Stash")
map("<leader>gd", "<cmd>Telescope git_bcommits<cr>", "Git Bcommits (current buffer commit diff)")
map("<leader>gl", "<cmd>GitBlameToggle<cr>", "Git Blame")

map("<leader>lr", "<cmd>Telescope lsp_references<cr>", "LSP References")
map("<leader>li", "<cmd>Telescope lsp_incoming_calls<cr>", "LSP Incoming Calls")
map("<leader>lo", "<cmd>Telescope lsp_outgoing_calls<cr>", "LSP Outgoing Calls")
map("<leader>ls", "<cmd>Telescope lsp_document_symbols<cr>", "LSP Document Symbols")
map("<leader>ld", "<cmd>Telescope diagnostics<cr>", "LSP Diagnostics")
map("<leader>lf", function()
  for _, client in ipairs(vim.lsp.get_clients()) do
    client:stop()
  end
  vim.cmd("edit")
end, "LSP Server Force Restart")
map("<leader>lh", function()
  for _, client in pairs(vim.lsp.get_clients()) do
    if client.server_capabilities.inlayHintProvider then
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ 0 }), { 0 })
    end
  end
end, "Toggle Inlay Hints")
map("<F8>", "<cmd>Navbuddy<cr>", "Navbuddy")
map("<F6>", "<cmd>lsp restart clangd<cr>", "clangd restart")

map("<leader>ml", "<cmd>SessionManager load_session<cr>", "Load Session")
map("<leader>mt", "<cmd>SessionManager load_last_session<cr>", "Load Last Session")
map("<leader>ms", "<cmd>SessionManager save_current_session<cr>", "Save Current Session")

map("<leader>s", "<Plug>(leap)", "leap.nvim: forward search")
map("<leader>S", "<Plug>(leap-from-window)", "leap.nvim: backward search")
map("<C-n>", "<cmd>Neotree toggle=true<CR>", "Neo Tree")

map("<leader>bd", "<cmd>bp|bd #<cr>", "Close Buffer")
map("<C-h>", "<cmd>bprevious<cr>", "Go to Left Buffer")
map("<C-l>", "<cmd>bnext<cr>", "Go to Right Buffer")

map("<leader>]", ':vsp <CR>:exec("tag ".expand("<cword>"))<CR>', "Ctags Vertical Split")

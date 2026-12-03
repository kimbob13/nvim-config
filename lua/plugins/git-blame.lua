return {
  "f-person/git-blame.nvim",
  cmd = {
    "GitBlameToggle",
    "GitBlameEnable",
    "GitBlameDisable",
    "GitBlameOpenCommitURL",
    "GitBlameOpenFileURL",
    "GitBlameCopySHA",
    "GitBlameCopyCommitURL",
    "GitBlameCopyFileURL",
    "GitBlameCopyPRURL",
  },
  config = function()
    require("gitblame").setup({
      enabled = false,
      highlight_group = "Question",
    })
  end,
}

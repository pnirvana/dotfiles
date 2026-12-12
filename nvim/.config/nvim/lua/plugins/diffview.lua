-- Diff viewer; also used by ATF (`atf diff --open`, board key d) via ~/.config/atf/config.json.
return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles", "DiffviewFocusFiles" },
  keys = {
    { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Diffview (working tree)" },
    { "<leader>gV", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview file history" },
  },
  opts = {},
}

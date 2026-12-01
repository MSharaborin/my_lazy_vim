if vim.fn.maparg("<Space>hU", "n") == "" then
  vim.keymap.set("n", "<Space>hU", "<Cmd>help unity-help<CR>", { desc = "Справочник Unity и C#" })
end

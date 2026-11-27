if vim.fn.maparg("<Space>hg", "n") == "" then
  vim.keymap.set("n", "<Space>hg", "<Cmd>help go-help<CR>", { desc = "Справочник Go" })
end

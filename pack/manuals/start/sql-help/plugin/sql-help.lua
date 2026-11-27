if vim.fn.maparg("<Space>hs", "n") == "" then
  vim.keymap.set("n", "<Space>hs", "<Cmd>help sql-help<CR>", { desc = "Справочник SQL" })
end

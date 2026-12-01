if vim.fn.maparg("<Space>hc", "n") == "" then
  vim.keymap.set("n", "<Space>hc", "<Cmd>help c-help<CR>", { desc = "Справочник C23" })
end

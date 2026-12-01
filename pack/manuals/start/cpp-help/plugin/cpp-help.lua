if vim.fn.maparg("<Space>hC", "n") == "" then
  vim.keymap.set("n", "<Space>hC", "<Cmd>help cpp-help<CR>", { desc = "Справочник C++23" })
end

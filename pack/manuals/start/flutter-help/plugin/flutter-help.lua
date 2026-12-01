if vim.fn.maparg("<Space>hf", "n") == "" then
  vim.keymap.set("n", "<Space>hf", "<Cmd>help flutter-help<CR>", { desc = "Справочник Flutter и Dart" })
end

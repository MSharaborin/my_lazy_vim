if vim.fn.maparg("<Space>hR", "n") == "" then
  vim.keymap.set("n", "<Space>hR", "<Cmd>help react-help<CR>", { desc = "Справочник React" })
end

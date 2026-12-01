if vim.fn.maparg("<Space>hu", "n") == "" then
  vim.keymap.set("n", "<Space>hu", "<Cmd>help unreal-help<CR>", { desc = "Справочник Unreal Engine 5" })
end

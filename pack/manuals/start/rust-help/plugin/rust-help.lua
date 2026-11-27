if vim.fn.maparg("<Space>hr", "n") == "" then
  vim.keymap.set("n", "<Space>hr", "<Cmd>help rust-help<CR>", { desc = "Справочник Rust" })
end

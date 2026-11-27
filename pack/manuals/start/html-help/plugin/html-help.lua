if vim.fn.maparg("<Space>hH", "n") == "" then
  vim.keymap.set("n", "<Space>hH", "<Cmd>help html-help<CR>", { desc = "Справочник HTML, CSS и Tailwind" })
end

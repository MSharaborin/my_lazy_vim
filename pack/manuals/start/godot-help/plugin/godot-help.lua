if vim.fn.maparg("<Space>hG", "n") == "" then
  vim.keymap.set("n", "<Space>hG", "<Cmd>help godot-help<CR>", { desc = "Справочник Godot и GDScript" })
end

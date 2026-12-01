vim.filetype.add({ extension = { mongo = "mongo", mongodb = "mongo", mongosh = "mongo" } })

if vim.fn.maparg("<Space>hm", "n") == "" then
  vim.keymap.set("n", "<Space>hm", "<Cmd>help mongo-help<CR>", { desc = "Справочник MongoDB" })
end

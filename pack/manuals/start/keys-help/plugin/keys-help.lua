local open = "<Cmd>help keys-help<CR>"
local opts = { desc = "Шпаргалка Neovim" }

vim.keymap.set("n", "<leader>hk", open, opts)
vim.keymap.set({ "n", "i", "v" }, "<F1>", open, opts)

vim.api.nvim_create_autocmd("FileType", {
  pattern = "help",
  callback = function(event)
    local buf = event.buf
    if vim.bo[buf].buftype == "help" and vim.fs.basename(vim.api.nvim_buf_get_name(buf)) == "keys-help.txt" then
      for _, key in ipairs({ "q", "<Esc>", "<F1>" }) do
        vim.keymap.set("n", key, "<Cmd>close<CR>", { buffer = buf, nowait = true, desc = "Закрыть шпаргалку" })
      end
    end
  end,
})

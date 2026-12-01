if vim.fn.maparg("<Space>ha", "n") == "" then
  vim.keymap.set("n", "<Space>ha", "<Cmd>help asm-help<CR>", { desc = "Ассемблер и WebAssembly" })
end

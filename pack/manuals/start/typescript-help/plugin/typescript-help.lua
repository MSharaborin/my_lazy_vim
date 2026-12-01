local languages = {
  javascript = "javascript",
  javascriptreact = "javascript",
  typescript = "typescript",
  typescriptreact = "typescript",
}

if vim.fn.maparg("<Space>ht", "n") == "" then
  vim.keymap.set("n", "<Space>ht", function()
    local lang = languages[vim.bo.filetype]
    if not lang or lang == "javascript" then
      if #vim.api.nvim_get_runtime_file("doc/javascript-help.txt", false) == 0 then
        lang = "typescript"
      end
    end
    vim.cmd.help(lang and lang .. "-help" or "typescript-javascript-menu")
  end, { desc = "Справочники TypeScript и JavaScript" })
end

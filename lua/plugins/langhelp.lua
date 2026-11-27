-- LazyVim загружает локальные пакеты через lazy.nvim.
local specs = {}
local paths = vim.fn.glob(vim.fn.stdpath("config") .. "/pack/manuals/start/*", false, true)
for _, dir in ipairs(paths) do
  local name = vim.fs.basename(dir)
  if name == "langhelp" or (name:match("%-help$") and vim.fn.filereadable(dir .. "/doc/" .. name .. ".txt") == 1) then
    specs[#specs + 1] = { dir = dir, lazy = false }
  end
end

-- В командной строке стрелки обычно перебирают историю команд.
local function navigate(action)
  return function(cmp)
    if vim.fn.getcmdtype() == ":" and vim.fn.getcmdline():match("^%s*LangHelp%s") and cmp.is_menu_visible() then
      return cmp[action]({ auto_insert = true })
    end
  end
end

specs[#specs + 1] = {
  "saghen/blink.cmp",
  optional = true,
  opts = {
    cmdline = {
      keymap = {
        ["<Down>"] = { navigate("select_next"), "fallback" },
        ["<Up>"] = { navigate("select_prev"), "fallback" },
      },
    },
  },
}
return specs

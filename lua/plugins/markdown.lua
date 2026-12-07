-- <leader>mr переключает предпросмотр текущего Markdown-файла в Neovim.
-- <leader>mp открывает HTML-предпросмотр в браузере.

local M = {}

local function notify(msg, level)
  vim.notify(msg, level or vim.log.levels.INFO, { title = "Markdown" })
end

-- ── MD-линтер (markdownlint): вкл/выкл все ошибки ────────────────────────────
M.md_lint_on = true

local function toggle_md_lint()
  M.md_lint_on = not M.md_lint_on
  local ok, lint = pcall(require, "lint")
  if ok then
    if M.md_lint_on then
      -- Включили: перезапустить линтер (condition уже true)
      lint.try_lint()
    else
      -- Выключили: очистить уже показанные ошибки.
      -- НЕ вызываем try_lint() — он запустил бы линтер в обход condition.
      vim.diagnostic.reset(nil, { namespace = lint.get_namespace("markdownlint-cli2") })
    end
  end
  notify(M.md_lint_on and "MD-линтер включён" or "MD-линтер отключён (все ошибки скрыты)",
    M.md_lint_on and vim.log.levels.INFO or vim.log.levels.WARN)
end

-- Окна одного файла могут иметь разные настройки редактирования.
local reading_layout = {
  number = false,
  relativenumber = false,
  colorcolumn = "",
  signcolumn = "no",
  wrap = true,
  linebreak = true,
  spell = false,
}

local function set_reading_layout(ctx, reading)
  local layouts = vim.b[ctx.buf].markdown_edit_layouts or {}
  -- Новый split наследует уже применённый режим чтения исходного окна.
  local previous = tostring(vim.fn.win_getid(vim.fn.winnr("#")))
  local inherited = layouts[previous] or select(2, next(layouts))
  for _, win in ipairs(vim.fn.win_findbuf(ctx.buf)) do
    local id = tostring(win)
    local opts = vim.wo[win][0]
    local saved = layouts[id]
    if not saved and (reading or inherited) then
      local current = {}
      for name in pairs(reading_layout) do
        current[name] = opts[name]
      end
      saved = vim.deep_equal(current, reading_layout) and inherited or current
    end
    if reading and not layouts[id] then
      layouts[id] = saved
      for name, value in pairs(reading_layout) do
        opts[name] = value
      end
    elseif not reading and saved then
      for name, value in pairs(saved) do
        opts[name] = value
      end
      layouts[id] = nil
    end
  end
  vim.b[ctx.buf].markdown_edit_layouts = next(layouts) and layouts or nil
end

return {
  -- Полный рендер markdown в буфере
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      enabled = false,
      heading = {
        sign = false,
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
      },
      checkbox = { enabled = true },
      anti_conceal = { enabled = false },
      on = {
        render = function(ctx)
          set_reading_layout(ctx, true)
        end,
        clear = function(ctx)
          set_reading_layout(ctx, false)
        end,
      },
    },
    keys = {
      {
        "<leader>mr",
        "<cmd>RenderMarkdown buf_toggle<cr>",
        ft = "markdown",
        desc = "Предпросмотр Markdown в Neovim",
      },
      { "<leader>mD", toggle_md_lint, desc = "🚫 Показать / скрыть все MD-ошибки" },
    },
  },

  -- Превью в браузере
  {
    "iamcco/markdown-preview.nvim",
    keys = {
      { "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", ft = "markdown", desc = "🌐 Превью в браузере" },
    },
  },

  -- Линтер markdown: отключаем MD031/MD029 (см. ~/.markdownlint-cli2.yaml)
  -- и даём хоткей <leader>mD для полного вкл/выкл всех MD-ошибок
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = function(_, opts)
      opts.linters = opts.linters or {}
      opts.linters["markdownlint-cli2"] = {
        args = { "-", "--config", vim.fn.expand("~/.markdownlint-cli2.yaml") },
        condition = function()
          return M.md_lint_on
        end,
      }
      return opts
    end,
  },
}

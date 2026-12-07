return {
  {
    "folke/which-key.nvim",
    lazy = false, -- грузить сразу: иначе при сбое VeryLazy Space ведёт себя как «движение вправо»
    opts = function(_, opts)
      opts.spec = opts.spec or {}
      vim.list_extend(opts.spec, {
        { "<leader>d", group = "🐛 Отладка", icon = "🐛" },
        { "<leader>k", group = "🐳 Docker", icon = "🐳" },
        { "<leader>T", group = "📟 Терминал", icon = "📟" },
        { "<leader>TT", desc = "🖥️ Внешний терминал (окно iTerm)" },
        { "<leader>p", group = "🐍 Python", icon = "🐍" },
        { "<leader>r", group = "🔄 REPL (Python)", icon = "🔄" },
        { "<leader>R", group = "🦀 Rust", icon = "🦀" },
        { "<leader>g", group = "🌿 Git", icon = "🌿" },
        { "<leader>gx", group = "Конфликты Git" },
        { "<leader>gh", group = "📝 Git hunk", icon = "📝" },
        { "<leader>D", group = "🗄️  Базы данных", icon = "🗄️" },
        { "<leader>t", group = "🧪 Тесты", icon = "🧪" },
        { "<leader>G", group = "🐹 Go", icon = "🐹" },
        { "<leader>h", group = "❓ Справка", icon = "❓" },
        { "<leader>c", group = "💡 Код / LSP", icon = "💡" },
        { "<leader>u", group = "🎨 UI / Вид", icon = "🎨" },
        { "<leader>s", group = "🔍 Поиск", icon = "🔍" },
        { "<leader>f", group = "📁 Файлы", icon = "📁" },
        { "<leader>b", group = "📄 Буферы", icon = "📄" },
        { "<leader>e", group = "📂 Explorer", icon = "📂" },
        { "<leader>w", group = "🪟 Окна", icon = "🪟" },
        { "<leader>q", group = "⏻  Выход", icon = "⏻" },
        { "<leader>x", group = "⚠️  Диагностика", icon = "⚠️" },

        { "<leader>hk", desc = "📚 Открыть справку" },
        { "<leader>K", desc = "📚 Открыть справку" },
        { "<F1>", desc = "📚 Открыть справку" },
        { "<leader>pv", desc = "🐍 Выбрать Python venv" },
        { "<leader>pr", desc = "🚀 Запустить Python файл" },
        { "<leader>pR", desc = "🚀 Python с аргументами" },
        { "<leader>pf", desc = "🔧 Ruff: исправить всё" },
        { "<leader>pi", desc = "📦 Ruff: упорядочить импорты" },
        { "<leader>pF", desc = "🎨 Ruff: форматировать" },
        { "<leader>px", desc = "🔧 Ruff CLI: check --fix" },
        { "<leader>eb", desc = "📄 Буферы (Snacks)" },
        { "<leader>eg", desc = "🌿 Git: панель коммита (Commit / Push)" },
        { "<leader>bd", desc = "❌ Закрыть буфер" },
        { "<leader>bo", desc = "❌ Закрыть другие буферы" },
        { "<leader>bD", desc = "❌ Закрыть буфер принудительно" },
        { "<leader>gl", desc = "📜 История коммитов" },
        { "<leader>go", desc = "🌳 Граф коммитов" },
        { "<leader>gO", desc = "🐙 GitHub PR: список/ревью (Octo)" },
        { "<leader>gA", desc = "👤 Annotate весь файл (blame)" },
        { "<leader>gB", desc = "🌿 Ветки: выбрать/переключить" },
        { "<leader>gs", desc = "✅ Git status (Tab = stage)" },
        { "<leader>gc", desc = "✍  Commit (буфер)" },
        { "<leader>gd", desc = "📊 Diff: изменённые файлы" },
        { "<leader>gD", desc = "❌ Закрыть Diff" },
        { "<leader>gM", desc = "▶  Rebase/Merge: continue" },
        { "<leader>gm", desc = "⏹  Rebase/Merge: abort" },
        { "]h", desc = "➡ Следующий hunk" },
        { "[h", desc = "⬅ Предыдущий hunk" },
        { "]x", desc = "➡ Следующий конфликт" },
        { "[x", desc = "⬅ Предыдущий конфликт" },
      })
      opts.preset = opts.preset or "modern"
      opts.delay = 300
      return opts
    end,
    keys = {
      {
        "<leader>?",
        function()
          vim.schedule(function()
            require("which-key").show({ global = false })
          end)
        end,
        desc = "📚 which-key (буфер)",
      },
    },
  },
}

local function manuals()
  local result = {}
  for _, dir in ipairs(vim.api.nvim_list_runtime_paths()) do
    local package = vim.fs.basename(dir)
    local lang = package:match("^([%w_+.-]+)%-help$")
    if lang and not result[lang] and vim.fn.filereadable(dir .. "/doc/" .. package .. ".txt") == 1 then
      local tags = dir .. "/doc/tags"
      if vim.fn.filereadable(tags) == 1 then
        result[lang] = tags
      end
    end
  end
  return result
end

local indices = {}
local function index(lang, path)
  local stat = vim.uv.fs_stat(path)
  local cached = indices[path]
  if cached and cached.mtime == stat.mtime.sec and cached.nsec == stat.mtime.nsec and cached.size == stat.size then
    return cached
  end

  local tags, names = {}, {}
  local prefix = lang .. "-"
  for _, line in ipairs(vim.fn.readfile(path)) do
    local tag = line:match("^([^\t]+)\t")
    if tag and vim.startswith(tag, prefix) then
      local short = tag:sub(#prefix + 1)
      local name = short:match("^api%-module%-(.+)$") or short:match("^api%-(.+)$") or short:match("^keyword%-(.+)$")
      if not name or tags[name] then
        name = short
      end
      tags[short], tags[name] = tag, tag
      names[name] = true
    end
  end
  cached = { tags = tags, names = names, mtime = stat.mtime.sec, nsec = stat.mtime.nsec, size = stat.size }
  indices[path] = cached
  return cached
end

local function matches(candidates, query)
  local first, rest = {}, {}
  query = vim.fn.tolower(query)
  for name in pairs(candidates) do
    local pos = vim.fn.tolower(name):find(query, 1, true)
    if pos then
      table.insert(pos == 1 and first or rest, name)
    end
  end
  table.sort(first)
  table.sort(rest)
  return vim.list_extend(first, rest)
end

local function browse(title, commands)
  if #commands == 0 then
    vim.notify("Совпадений нет", vim.log.levels.INFO)
    return
  end
  vim.cmd("botright 12new")
  local buf = vim.api.nvim_get_current_buf()
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].swapfile = false
  vim.bo[buf].filetype = "langhelp"
  vim.wo.cursorline = true
  vim.wo.wrap = false
  local lines = { title, "↑/↓ или j/k — выбор   / — поиск   Enter — открыть   q — закрыть", "" }
  for _, cmd in ipairs(commands) do
    lines[#lines + 1] = ":LangHelp " .. cmd
  end
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false
  vim.api.nvim_win_set_cursor(0, { 4, 0 })
  for _, key in ipairs({ "q", "<Esc>" }) do
    vim.keymap.set("n", key, "<Cmd>close<CR>", { buffer = buf, silent = true })
  end
  vim.keymap.set("n", "<CR>", function()
    local cmd = commands[vim.api.nvim_win_get_cursor(0)[1] - 3]
    if cmd then
      vim.cmd.close()
      vim.api.nvim_cmd({ cmd = "LangHelp", args = vim.split(cmd, " ", { plain = true }) }, {})
    end
  end, { buffer = buf, silent = true })
end

local function topic_names(lang, data, query)
  if vim.startswith(query, lang .. "-") then
    local found = {}
    for _, tag in pairs(data.tags) do
      found[tag] = true
    end
    return matches(found, query)
  end
  return matches(data.names, query)
end

local function open(args)
  local libs = manuals()
  local lang, topic
  if args then
    lang, topic = args[1], args[2]
    if lang == "sql" and topic then
      topic = vim.fn.tolower(table.concat(args, "-", 2))
    end
  else
    local filetype = vim.bo.filetype
    local jsx = filetype == "javascriptreact" or filetype == "typescriptreact"
    local id = jsx and (libs.react and "react" or filetype:gsub("react$", "")) or filetype
    if id == "gdresource" and libs.godot then
      id = "godot"
    end
    if id == "cs" and libs.csharp then
      id = "csharp"
    end
    local filename = vim.api.nvim_buf_get_name(0)
    if (id == "nasm" or id == "masm") and libs.asm then
      id = "asm"
    end
    if libs.wasm and (id == "wat" or id == "wast" or vim.endswith(filename, ".wasm")) then
      id = "wasm"
    end
    if libs.unreal and (vim.endswith(filename, ".uproject") or vim.endswith(filename, ".uplugin")
        or vim.endswith(filename, ".Build.cs") or vim.endswith(filename, ".Target.cs")) then
      id = "unreal"
    end
    if libs[id] then
      lang = id
    end
  end
  if not lang then
    browse("Локальные справочники", matches(libs, ""))
    return
  end
  if args and #args > 2 and lang ~= "sql" then
    vim.notify("Используйте :LangHelp справочник тема", vim.log.levels.WARN)
    return
  end
  if not libs[lang] then
    -- Короткая форма из прежних версий, например :LangHelp json.loads.
    local choices = {}
    if not topic then
      for _, id in ipairs(matches(libs, "")) do
        local data = index(id, libs[id])
        local key = vim.startswith(lang, id .. "-") and lang:sub(#id + 2) or lang
        if data.tags[key] then
          choices[#choices + 1] = id .. " " .. key
        end
      end
    end
    if #choices == 1 then
      lang, topic = unpack(vim.split(choices[1], " ", { plain = true }))
    elseif #choices > 1 then
      browse("Выберите справочник для темы " .. lang, choices)
      return
    else
      vim.notify("Справочник или тема не найдены. :LangHelp открывает список справочников.", vim.log.levels.WARN)
      return
    end
  end
  if not topic then
    vim.cmd.help(lang .. "-help")
    return
  end
  local data = index(lang, libs[lang])
  local key = vim.startswith(topic, lang .. "-") and topic:sub(#lang + 2) or topic
  local tag = data.tags[key]
  if not tag and vim.fn.strchars(key) < #key then
    tag = data.tags[vim.fn.tolower(key)]
  end
  if topic ~= "?" and tag then
    vim.cmd.help(tag)
    return
  end
  local commands = topic_names(lang, data, topic == "?" and "" or topic)
  for i, name in ipairs(commands) do
    commands[i] = lang .. " " .. name
  end
  browse("Темы справочника " .. lang, commands)
end

vim.api.nvim_create_user_command("LangHelp", function(opts)
  open(opts.fargs)
end, {
  nargs = "*",
  desc = "Выбор справочника и темы локальной справки",
  complete = function(lead, line, cursor)
    local libs = manuals()
    local before = line:sub(1, cursor - #lead)
    local lang = before:match("LangHelp%s+(%S+)%s+$")
    if lang and libs[lang] then
      return topic_names(lang, index(lang, libs[lang]), lead)
    end
    return matches(libs, lead)
  end,
})

if vim.fn.maparg("<Space>h", "n") == "" then
  vim.keymap.set("n", "<Space>h", function()
    open()
  end, { desc = "Справочник по языку буфера" })
end

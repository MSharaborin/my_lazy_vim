local M = {}
local uv = vim.uv
local filename = ".nvim-python.json"
local windows = vim.fn.has("win32") == 1
local separator = windows and ";" or ":"

local function is_absolute(path)
  return vim.startswith(path, "/") or windows and (vim.startswith(path, "\\") or path:match("^%a:") ~= nil)
end

local function project_root(path)
  local markers = { filename }
  local spec = vim.g.root_spec
  if type(spec) == "table" and type(spec[1]) == "table" then
    vim.list_extend(markers, spec[1])
  end
  return vim.fs.root(path, { markers })
end

local function notify_error(message)
  vim.notify(message, vim.log.levels.WARN, { title = "Python Source Roots" })
end

local function read_config(file)
  local stat, err, code = uv.fs_lstat(file)
  if code == "ENOENT" then
    return { source_roots = {} }
  end
  if not stat then
    return nil, err
  end
  if stat.type ~= "file" then
    return nil, "ожидался обычный файл"
  end

  local ok, lines = pcall(vim.fn.readfile, file)
  if not ok then
    return nil, lines
  end
  local decoded, config = pcall(vim.json.decode, table.concat(lines, "\n"))
  if not decoded then
    return nil, "некорректный JSON"
  end
  if type(config) ~= "table" or not vim.islist(config.source_roots) then
    return nil, "ожидался массив source_roots"
  end
  for _, path in ipairs(config.source_roots) do
    if type(path) ~= "string" or path == "" or is_absolute(path) or path:find("\0", 1, true) then
      return nil, "source_roots должен содержать относительные пути"
    end
  end
  return config
end

local function write_config(file, config)
  local data = vim.json.encode(config) .. "\n"
  local fd, temporary = uv.fs_mkstemp(file .. ".XXXXXX")
  if not fd then
    return nil, temporary
  end

  local bytes, write_err = uv.fs_write(fd, data, 0)
  local closed, close_err = uv.fs_close(fd)
  if bytes ~= #data or not closed then
    uv.fs_unlink(temporary)
    return nil, write_err or close_err or "неполная запись файла"
  end
  local renamed, rename_err = uv.fs_rename(temporary, file)
  if not renamed then
    uv.fs_unlink(temporary)
  end
  return renamed, rename_err
end

local function source_project(target)
  local path = target and target ~= "" and uv.fs_realpath(target)
  return path and project_root(path)
end

local function resolve_paths(root, roots)
  local paths = {}
  for _, relative in ipairs(roots) do
    local directory = uv.fs_realpath(vim.fs.joinpath(root, relative))
    if directory and vim.fs.relpath(root, directory) and not directory:find(separator, 1, true) then
      if vim.fn.isdirectory(directory) == 1 then
        table.insert(paths, directory)
      end
    end
  end
  return paths
end

local function read_paths(root)
  local file = vim.fs.joinpath(root, filename)
  local config, err = read_config(file)
  if not config then
    notify_error(file .. "\n" .. err)
    return
  end
  return resolve_paths(root, config.source_roots)
end

local function update_pyright(client, paths)
  local configured_paths = vim.tbl_get(client.config.settings or {}, "python", "analysis", "extraPaths") or {}
  local extra_paths = vim.list.unique(vim.list_extend(vim.deepcopy(configured_paths), paths))
  local active_paths = vim.tbl_get(client.settings, "python", "analysis", "extraPaths") or {}
  if vim.deep_equal(active_paths, extra_paths) then
    return
  end

  client.settings = vim.tbl_deep_extend("force", client.settings, {
    python = { analysis = { extraPaths = extra_paths } },
  })
  client:notify("workspace/didChangeConfiguration", { settings = client.settings })
end

function M.configure_pyright(client)
  local root = source_project(client.root_dir)
  local paths = root and read_paths(root)
  if paths then
    update_pyright(client, paths)
  end
end

function M.toggle(directory, explorer_cwd)
  local cwd = uv.fs_realpath(explorer_cwd)
  local folder = directory and uv.fs_realpath(directory)
  if not cwd or not folder or vim.fn.isdirectory(folder) ~= 1 then
    notify_error("Выбери папку в Explorer")
    return
  end

  local explorer_root = project_root(cwd) or cwd
  local root = project_root(folder) or cwd
  local relative = vim.fs.relpath(root, folder)
  if not relative or not vim.fs.relpath(explorer_root, root) then
    notify_error("Выбранная папка находится за пределами проекта")
    return
  end
  if folder:find(separator, 1, true) then
    notify_error("Путь к папке содержит разделитель PYTHONPATH: " .. separator)
    return
  end

  local file = vim.fs.joinpath(root, filename)
  local config, read_err = read_config(file)
  if not config then
    notify_error(file .. "\n" .. read_err)
    return
  end
  local roots = config.source_roots
  local updated = vim.tbl_filter(function(path)
    return vim.fs.normalize(path, { expand_env = false }) ~= relative
  end, roots)
  local added = #roots == #updated
  if added then
    table.insert(updated, relative)
  end
  config.source_roots = updated

  local written, write_err = write_config(file, config)
  if not written then
    notify_error(file .. "\n" .. write_err)
    return
  end
  local paths = resolve_paths(root, updated)
  for _, client in ipairs(vim.lsp.get_clients({ name = "pyright" })) do
    if source_project(client.root_dir) == root then
      update_pyright(client, paths)
    end
  end
  local action = added and "Отмечена папка " or "Снята отметка с папки "
  vim.notify(action .. relative, vim.log.levels.INFO, { title = "Python Source Roots" })
  return true
end

function M.pythonpath(target, inherited)
  local root = source_project(target)
  local paths = root and read_paths(root)
  if not paths or #paths == 0 then
    return
  end
  if inherited == nil then
    inherited = vim.env.PYTHONPATH
  end
  if type(inherited) == "string" and inherited ~= "" then
    table.insert(paths, inherited)
  end
  return table.concat(paths, separator)
end

function M.dap_pythonpath(config)
  local target = config.cwd or vim.api.nvim_buf_get_name(0)
  if type(config.program) == "string" and config.program ~= "" then
    target = config.program
    if config.cwd and not is_absolute(target) then
      target = vim.fs.joinpath(config.cwd, target)
    end
  end
  return M.pythonpath(target, config.env and config.env.PYTHONPATH)
end

return M

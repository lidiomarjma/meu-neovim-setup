-- selene: allow(global_usage)
local M = {}

--- Obtém a localização do código que chamou o debug
function M.get_loc()
  local me = debug.getinfo(1, "S")
  local level = 2
  local info = debug.getinfo(level, "S")
  while info and (info.source == me.source or info.source == "@" .. vim.env.MYVIMRC or info.what ~= "Lua") do
    level = level + 1
    info = debug.getinfo(level, "S")
  end
  info = info or me
  local source = info.source:sub(2)
  -- Compatibilidade com Neovim 0.10+ (vim.uv)
  source = (vim.uv or vim.loop).fs_realpath(source) or source
  return source .. ":" .. info.linedefined
end

---@param value any
---@param opts? {loc:string}
function M._dump(value, opts)
  opts = opts or {}
  ---@cast opts {loc:string}
  opts.loc = opts.loc or M.get_loc()

  if vim.in_fast_event() then
    return vim.schedule(function()
      M._dump(value, opts)
    end)
  end

  opts.loc = vim.fn.fnamemodify(opts.loc, ":~:.")
  local msg = vim.inspect(value)
  vim.notify(msg, vim.log.levels.INFO, {
    title = "Debug: " .. opts.loc,
    on_open = function(win)
      vim.wo[win].conceallevel = 3
      vim.wo[win].concealcursor = ""
      vim.wo[win].spell = false
      local buf = vim.api.nvim_win_get_buf(win)
      if not pcall(vim.treesitter.start, buf, "lua") then
        vim.bo[buf].filetype = "lua"
      end
    end,
  })
end

--- Função principal chamada pelo alias ds()
function M.dump(...)
  local args = { ... }
  local value ---@type any
  if vim.tbl_isempty(args) then
    value = nil
  else
    value = #args <= 1 and args[1] or args
  end
  M._dump(value)
end

-- Ferramentas extras para seu dia a dia Fullstack
function M.lsp_status()
  local clients = vim.lsp.get_clients()
  M.dump(clients)
end

function M.mem_usage()
  local usage = collectgarbage("count") / 1024
  vim.notify(string.format("Memória Lua: %.2f MB", usage), vim.log.levels.INFO, { title = "Performance" })
end

return M

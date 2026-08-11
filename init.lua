-- =======================================================
-- MÓDULOS ESSENCIAIS E FERRAMENTAS DE DEBUG
-- =======================================================
if vim.loader then
  vim.loader.enable()
end

-- Criamos a global ds apontando para o módulo util.debug
-- O pcall evita erros caso o arquivo lua/util/debug.lua não exista
local status, debug_util = pcall(require, "util.debug")
if status then
  _G.ds = function(...)
    debug_util.dump(...)
  end
  -- Faz com que o comando nativo vim.print use o seu dump
  vim.print = _G.ds
else
  -- Fallback caso o módulo de debug não seja encontrado
  _G.ds = print
end

-- =======================================================
-- CARREGAMENTO PRINCIPAL DE PLUGINS (Chama o lazy.lua)
-- =======================================================
require("config.lazy")

-- =======================================================
-- LEADER (deve ser definido antes de qualquer plugin)
-- =======================================================
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- =======================================================
-- LAZYVIM: seleção de ferramentas
-- =======================================================
vim.g.lazyvim_prettier_needs_config = true
vim.g.lazyvim_picker = "telescope"
vim.g.lazyvim_cmp = "blink.cmp"

-- =======================================================
-- APARÊNCIA
-- =======================================================
vim.opt.termguicolors = true
vim.opt.background = "dark"

-- Fundo transparente
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })

-- =======================================================
-- ENCODING
-- =======================================================
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

-- =======================================================
-- INTERFACE
-- =======================================================
vim.opt.number = true -- Número da linha atual
vim.opt.relativenumber = true -- Números relativos (saltos rápidos)
vim.opt.title = true
vim.opt.mouse = "a" -- Foco total no teclado
vim.opt.scrolloff = 10 -- 10 linhas de contexto ao rolar
vim.opt.cmdheight = 0 -- Linha de comando oculta (interface moderna)
vim.opt.laststatus = 3 -- Barra de status global única
vim.opt.showcmd = true

-- Colunas da esquerda
vim.opt.foldcolumn = "1"
vim.opt.numberwidth = 2
vim.opt.signcolumn = "yes" -- Coluna de erros sempre aberta (LSP não "pula")

-- =======================================================
-- PERFORMANCE / LSP
-- =======================================================
vim.opt.updatetime = 250 -- Resposta rápida do LSP (250ms)

-- =======================================================
-- QUEBRA DE LINHA
-- =======================================================
vim.opt.wrap = true
vim.opt.linebreak = true -- Não quebra palavras ao meio
vim.opt.breakindent = true -- Mantém indentação na linha quebrada

-- =======================================================
-- INDENTAÇÃO & TABULAÇÃO
-- =======================================================
vim.opt.expandtab = true -- Espaços em vez de tabs
vim.opt.smarttab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2

-- =======================================================
-- BUSCA
-- =======================================================
vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.inccommand = "split" -- Preview de replace em tempo real

-- =======================================================
-- COMPORTAMENTO DO SISTEMA
-- =======================================================
vim.opt.clipboard = "unnamedplus"
vim.opt.backup = false
vim.opt.shell = "/bin/zsh"
vim.opt.backspace = { "start", "eol", "indent" }
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.splitkeep = "cursor"
vim.opt.path:append({ "**" })
vim.opt.runtimepath:append(vim.fn.stdpath("data") .. "/site")
-- =======================================================
-- ESTILO: undercurl para erros do LSP (linha ondulada)
-- =======================================================
vim.cmd([[let &t_Cs = "\e[4:3m"]])
vim.cmd([[let &t_Ce = "\e[4:0m"]])

-- =======================================================
-- FILETYPES
-- =======================================================
vim.cmd([[au BufNewFile,BufRead *.astro setf astro]])
vim.cmd([[au BufNewFile,BufRead Podfile setf ruby]])

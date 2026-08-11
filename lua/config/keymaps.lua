-- =======================================================
-- AMBIENTE
-- =======================================================
vim.opt.shell = "/usr/bin/zsh"

local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- =======================================================
-- 1. EDIÇÃO
-- =======================================================

-- Deletar sem sujar o registro
keymap.set("n", "x", '"_x')
keymap.set({ "n", "v" }, "<Leader>c", '"_c')
keymap.set({ "n", "v" }, "<Leader>C", '"_C')
keymap.set({ "n", "v" }, "<Leader>d", '"_d')
keymap.set({ "n", "v" }, "<Leader>D", '"_D')

-- Colar do registro 0 (último yank, sem contaminação de delete)
keymap.set("n", "<Leader>p", '"0p')
keymap.set("n", "<Leader>P", '"0P')
keymap.set("v", "<Leader>p", '"0p')

-- Incremento / decremento
keymap.set("n", "+", "<C-a>")
keymap.set("n", "-", "<C-x>")

-- Apagar palavra para trás sem sujar registro
keymap.set("n", "dw", 'vb"_d', { desc = "Apagar palavra para trás" })

-- Selecionar tudo
keymap.set("n", "<C-a>", "gg<S-v>G", { desc = "Selecionar tudo" })

-- Nova linha sem entrar em insert
keymap.set("n", "<Leader>o", "o<Esc>^Da", opts)
keymap.set("n", "<Leader>O", "O<Esc>^Da", opts)

-- Corrigir C-m / C-i (são o mesmo byte no terminal)
keymap.set("n", "<C-m>", "<C-i>", opts)

-- =======================================================
-- 2. NAVEGAÇÃO DE JANELAS E ABAS
-- =======================================================

-- Abas
keymap.set("n", "te", ":tabedit<Return>", opts)
-- NOTA: <Tab> e <S-Tab> são gerenciados pelo bufferline (plug-ui.lua)
-- Não redefinir aqui para evitar conflito silencioso

-- Splits
keymap.set("n", "ss", ":split<Return>", opts)
keymap.set("n", "sv", ":vsplit<Return>", opts)

-- Navegação entre janelas (sem C-h/j/k/l — gerenciados pelo vim-tmux-navigator)
keymap.set("n", "sh", "<C-w>h")
keymap.set("n", "sk", "<C-w>k")
keymap.set("n", "sj", "<C-w>j")
keymap.set("n", "sl", "<C-w>l")

-- Redimensionar janelas
keymap.set("n", "<C-w><left>", "<C-w><")
keymap.set("n", "<C-w><right>", "<C-w>>")
keymap.set("n", "<C-w><up>", "<C-w>+")
keymap.set("n", "<C-w><down>", "<C-w>-")

-- =======================================================
-- 3. CLIPBOARD DO SISTEMA
-- =======================================================
keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copiar para o sistema" })
keymap.set("n", "<leader>Y", [["+Y]], { desc = "Copiar linha para o sistema" })
keymap.set({ "n", "v" }, "<leader>v", [["+p]], { desc = "Colar do sistema" })

-- =======================================================
-- 4. LSP E DIAGNÓSTICOS
-- =======================================================
keymap.set("n", "gd", function()
  require("telescope.builtin").lsp_definitions({ reuse_win = false })
end, { desc = "LSP: Ir para Definição" })

-- C-j: próximo diagnóstico
-- NOTA: o vim-tmux-navigator usa C-j para navegar painéis, mas o guard
-- is_vim no tmux.conf garante que dentro do Neovim este mapa tem prioridade
keymap.set("n", "<C-j>", function()
  vim.diagnostic.goto_next({ count = 1, wrap = true })
end, opts)

-- =======================================================
-- 5. TMUX SPLITS DINÂMICOS (sem travar o Neovim)
-- =======================================================

-- Abre painel tmux horizontal ao lado (50%)
-- NOTA: usamos <leader>th aqui (tmux horizontal). O toggle de buffers
-- ocultos está em <leader>bh (definido no plug-editor.lua via close-buffers)
keymap.set("n", "<leader>th", ":silent !tmux split-window -h -p 50<CR>", opts)

-- Abre painel tmux vertical abaixo (50%)
keymap.set("n", "<leader>tv", ":silent !tmux split-window -v -p 50<CR>", opts)

-- =======================================================
-- 6. FUNÇÕES DE DESENVOLVIMENTO WEB
-- =======================================================

-- Abre um terminal lateral na raiz do projeto
local function start_command_in_term(command)
  local project_root = vim.fn.getcwd()
  vim.cmd("vsplit")
  local width = math.floor(vim.o.columns * 0.15)
  vim.cmd("vertical resize " .. width)
  vim.cmd("term cd " .. project_root .. ' && zsh -c "' .. command .. '"')
end

-- BrowserSync: detecta o arquivo atual e abre no browser via WSL
local function start_browser_sync()
  local project_root = vim.fn.getcwd()
  local relative_file = vim.fn.expand("%:.")
  local port = "3000"
  local url = "http://localhost:" .. port .. "/" .. relative_file

  local bs_cmd = string.format(
    "cd '%s' && browser-sync start --server '.' --files '**/*.html, **/*.css, **/*.js' --port %s --no-ui --no-open",
    project_root,
    port
  )

  start_command_in_term(bs_cmd)

  vim.defer_fn(function()
    vim.fn.jobstart({ "wslview", url }, { detach = true })
    print("🚀 BrowserSync iniciado em: " .. url)
  end, 2000)
end

-- Iniciar todos os serviços: npm dev (se tiver package.json) + BrowserSync
local function start_all_dev_services()
  local has_package = vim.fn.findfile("package.json", ".;") ~= ""
  if has_package then
    start_command_in_term("npm run dev")
    vim.defer_fn(function()
      start_browser_sync()
    end, 1000)
  else
    start_browser_sync()
  end
end

keymap.set("n", "<leader>dl", start_all_dev_services, { desc = "Dev: Iniciar tudo" })
keymap.set("n", "<leader>B", start_browser_sync, { desc = "Dev: Iniciar BrowserSync" })

-- =======================================================
-- 7. JAVA
-- =======================================================

-- Compilar e rodar o arquivo Java atual num split lateral (30%)
keymap.set("n", "<leader>rj", function()
  vim.cmd("write")

  local file_path = vim.fn.expand("%:p:h")
  local file_name = vim.fn.expand("%:t")
  local class_name = vim.fn.expand("%:t:r")

  vim.cmd("vsplit")
  local width = math.floor(vim.o.columns * 0.30)
  vim.cmd("vertical resize " .. width)

  local java_cmd = string.format(
    "cd '%s' && javac %s && java %s; echo; echo '--- Finalizado (Pressione ENTER) ---'; read",
    file_path,
    file_name,
    class_name
  )

  vim.cmd("term " .. java_cmd)
  print("☕ Java: Compilando e rodando " .. class_name)
end, { desc = "Java: Compilar e rodar" })

-- Limpar arquivos .class da pasta do arquivo atual
keymap.set("n", "<leader>jc", function()
  local folder = vim.fn.expand("%:p:h")
  local handle = io.popen("rm " .. folder .. "/*.class 2>&1")

  if handle then
    local result = handle:read("*a")
    handle:close()
    if result == "" or result == nil then
      print("🧹 Binários .class removidos com sucesso!")
    else
      print("⚠️  Info: " .. result:gsub("\n", ""))
    end
  else
    print("❌ Erro ao tentar executar o comando de limpeza.")
  end
end, { desc = "Java: Limpar .class", noremap = true, silent = true })

-- Renomear arquivo/pasta sob o cursor via mv
keymap.set("n", "<leader>rn", function()
  local current_name = vim.fn.expand("<cfile>")
  vim.api.nvim_feedkeys(":!mv " .. current_name .. " ", "n", false)
end, { desc = "Rename: arquivo/pasta sob o cursor" })

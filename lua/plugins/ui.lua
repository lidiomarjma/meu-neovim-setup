return {
  -- Tema solarized-osaka com transparência total
  {
    "craftzdog/solarized-osaka.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
    config = function(_, opts)
      require("solarized-osaka").setup(opts)
      vim.cmd([[colorscheme solarized-osaka]])
    end,
  },

  -- Noice: UI moderna para mensagens, cmdline e popupmenu
  {
    "folke/noice.nvim",
    opts = function(_, opts)
      -- Silencia o aviso "No information available" do LSP hover
      table.insert(opts.routes, {
        filter = { event = "notify", find = "No information available" },
        opts = { skip = true },
      })

      -- Envia notificações para notify_send quando o Neovim perde foco
      local focused = true
      vim.api.nvim_create_autocmd("FocusGained", {
        callback = function()
          focused = true
        end,
      })
      vim.api.nvim_create_autocmd("FocusLost", {
        callback = function()
          focused = false
        end,
      })

      table.insert(opts.routes, 1, {
        filter = {
          cond = function()
            return not focused
          end,
        },
        view = "notify_send",
        opts = { stop = false },
      })

      opts.commands = {
        all = {
          view = "split",
          opts = { enter = true, format = "details" },
          filter = {},
        },
      }

      -- Borda arredondada no popup de documentação do LSP
      opts.presets.lsp_doc_border = true
    end,
  },

  -- Bufferline: abas visuais no topo
  -- Tab / S-Tab navegam entre as abas (não conflita com keymaps.lua pois
  -- removemos os mapeamentos de tabnext/tabprev de lá)
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    keys = {
      { "<Tab>", "<Cmd>BufferLineCycleNext<CR>", desc = "Próxima aba" },
      { "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>", desc = "Aba anterior" },
    },
    opts = {
      options = {
        mode = "tabs",
        show_buffer_close_icons = false,
        show_close_icon = false,
      },
    },
  },

  -- Incline: nome do arquivo flutuante por janela
  {
    "b0o/incline.nvim",
    dependencies = { "craftzdog/solarized-osaka.nvim" },
    event = "BufReadPre",
    priority = 1200,
    config = function()
      local colors = require("solarized-osaka.colors").setup()
      require("incline").setup({
        highlight = {
          groups = {
            InclineNormal = { guibg = colors.magenta500, guifg = colors.base04 },
            InclineNormalNC = { guifg = colors.violet500, guibg = colors.base03 },
          },
        },
        window = { margin = { vertical = 0, horizontal = 1 } },
        render = function(props)
          local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
          if vim.bo[props.buf].modified then
            filename = "[+] " .. filename
          end
          local icon, color = require("nvim-web-devicons").get_icon_color(filename)
          return { { icon, guifg = color }, { " " }, { filename } }
        end,
      })
    end,
  },

  -- Lualine: barra de status com tema solarized-osaka
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      local LazyVim = require("lazyvim.util")
      opts.options = opts.options or {}
      opts.options.theme = "solarized-osaka"
      opts.sections.lualine_c[4] = {
        LazyVim.lualine.pretty_path({
          length = 0,
          relative = "cwd",
          modified_hl = "MatchParen",
          directory_hl = "",
          filename_hl = "Bold",
          modified_sign = "",
          readonly_icon = " 󰌾 ",
        }),
      }
    end,
  },

  -- Snacks: dashboard com ASCII art personalizado
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = [[
      ██████╗ ███████╗██╗   ██╗███╗   ███╗██╗██╗     ██╗      █████╗ 
      ██╔══██╗██╔════╝██║   ██║████╗ ████║██║██║     ██║     ██╔══██╗
      ██║  ██║█████╗  ██║   ██║██╔████╔██║██║██║     ██║     ███████║
      ██║  ██║██╔══╝  ╚██╗ ██╔╝██║╚██╔╝██║██║██║     ██║     ██╔══██║
      ██████╔╝███████╗ ╚████╔╝ ██║ ╚═╝ ██║██║███████╗███████╗██║  ██║
      ╚═════╝ ╚══════╝  ╚═══╝  ╚═╝     ╚═╝╚═╝╚══════╝╚══════╝╚═╝  ╚═╝
          ]],
        },
      },
    },
  },

  -- Zen Mode: foco total no arquivo atual
  {
    "folke/zen-mode.nvim",
    cmd = "ZenMode",
    keys = { { "<leader>z", "<cmd>ZenMode<cr>", desc = "Zen Mode" } },
  },
}

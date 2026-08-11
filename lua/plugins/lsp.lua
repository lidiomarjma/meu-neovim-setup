return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- Mostra hints de tipo inline (ex: tipos de variáveis em Java/TS)
      inlay_hints = { enabled = true },

      diagnostics = {
        float = {
          border = "rounded",
          timeout = 20000,
        },
      },

      servers = {
        -- CSS: silencia o erro "Unknown at rule @theme" do Tailwind v4
        cssls = {
          settings = {
            css = {
              lint = {
                unknownAtRules = "ignore",
              },
            },
          },
        },

        -- Tailwind: filetypes explícitos para cobrir JSX/TSX e frameworks
        tailwindcss = {
          filetypes = {
            "html",
            "css",
            "scss",
            "javascript",
            "typescript",
            "javascriptreact",
            "typescriptreact",
            "svelte",
            "astro",
          },
        },
        emmet_ls = {
          enabled = false,
        },
        -- Emmet: expansão de abreviações HTML/CSS
        emmet_language_server = {
          filetypes = {
            "html",
            "css",
            "scss",
            "javascriptreact",
            "typescriptreact",
            "astro",
            "svelte",
          },
          -- O init_options DEVE ficar aqui dentro
          init_options = {
            showExpandedAbbreviation = "always",
            showAbbreviationSuggestions = true,
            showSuggestionsAsSnippets = true,
          },
        },
      },
    },

    keys = {
      -- Toggle Inlay Hints (ex: ver tipos inline no Java)
      {
        "<leader>ti",
        function()
          vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
        end,
        desc = "LSP: Toggle Inlay Hints",
      },

      -- Toggle autoformat ao salvar
      {
        "<leader>tf",
        function()
          require("lazyvim.util").format.toggle()
        end,
        desc = "LSP: Toggle Autoformat",
      },
    },
  },
}

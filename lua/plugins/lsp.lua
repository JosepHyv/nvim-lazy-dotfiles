return {
  {
    "mason-org/mason.nvim",
    config = true,
    ensure_installed = {
      -- LSPs
      "ruff",
      "clangd",
      "typescript-language-server",
      "tailwindcss-language-server",
      "golangci-lint-language-server",
      "lua-language-server",
      "ccs-lsp",
      "pyright",
      -- formatters
      "black",
      "cpplint",
      "luacheck",
      "gopls",
      "golangci-lint",
    },
    -- opts = function(_, opts)
    --   vim.list_extend(opts.ensure_installed, {
    --     -- LSPs
    --     "ruff",
    --     "clangd",
    --     "typescript-language-server",
    --     "tailwindcss-language-server",
    --     "golangci-lint-language-server",
    --     "lua-language-server",
    --     "ccs-lsp",
    --     -- formatters
    --     "black",
    --     "cpplint",
    --     "luacheck",
    --     "gopls",
    --     "golangci-lint",
    --   })
    -- end,
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = true },
      servers = {
        ccsls = {},
        clangd = {},
        gopls = {
          analyses = {
            unusedparams = true,
          },
          staticcheck = true,
          gofumpt = true,
        },
        ruff = {
          settings = {
            codeAction = {
              disableRuleComment = { enable = true },
              fixViolation = { enable = true },
            },
            format = {
              args = {}, -- Additional arguments for Ruff formatter
            },
            lint = {
              args = {}, -- Additional arguments for Ruff linter
              enable = true,
              run = "onType", -- Run linting on every keystroke
            },
            showSyntaxErrors = true,
            organizeImports = true,
            fixAll = true,
          },
        },
        pyright = {},
        -- by sindo dotfiles
        tailwindcss = {
          root_dir = function(...)
            return require("lspconfig.util").root_pattern(".git")(...)
          end,
        },
        html = {},
        lua_ls = {
          -- enabled = false,
          single_file_support = true,
          settings = {
            Lua = {
              workspace = {
                checkThirdParty = false,
              },
              completion = {
                workspaceWord = true,
                callSnippet = "Both",
              },
              misc = {
                parameters = {
                  -- "--log-level=trace",
                },
              },
              hint = {
                enable = true,
                setType = false,
                paramType = true,
                paramName = "Disable",
                semicolon = "Disable",
                arrayIndex = "Disable",
              },
              doc = {
                privateName = { "^_" },
              },
              type = {
                castNumberToInteger = true,
              },
              diagnostics = {
                disable = { "incomplete-signature-doc", "trailing-space" },
                -- enable = false,
                groupSeverity = {
                  strong = "Warning",
                  strict = "Warning",
                },
                groupFileStatus = {
                  ["ambiguity"] = "Opened",
                  ["await"] = "Opened",
                  ["codestyle"] = "None",
                  ["duplicate"] = "Opened",
                  ["global"] = "Opened",
                  ["luadoc"] = "Opened",
                  ["redefined"] = "Opened",
                  ["strict"] = "Opened",
                  ["strong"] = "Opened",
                  ["type-check"] = "Opened",
                  ["unbalanced"] = "Opened",
                  ["unused"] = "Opened",
                },
                unusedLocalExclude = { "_*" },
              },
              format = {
                enable = false,
                defaultConfig = {
                  indent_style = "space",
                  indent_size = "2",
                  continuation_indent_size = "2",
                },
              },
            },
          },
        },
      },
      tsserver = {},
    },
  },
}

return {
  {
    "mason-org/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "ts_ls", "clangd" },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require("lspconfig")

      local on_attach_disable_diagnostics = function(client, bufnr)
        -- Disable diagnostics from the language server
        client.handlers["textDocument/publishDiagnostics"] = function() end
      end

      lspconfig.ts_ls.setup({
        on_attach = on_attach_disable_diagnostics,
      })
      lspconfig.lua_ls.setup({
        on_attach = on_attach_disable_diagnostics,
      })

      lspconfig.ts_ls.setup({
        on_attach = on_attach_disable_diagnostics,
      })

      lspconfig.clangd.setup({
        on_attach = on_attach_disable_diagnostics,
      })

      -- Setup diagnostic display config globally
      vim.diagnostic.config({
        virtual_text = {
          spacing = 4,
          format = function(diagnostic)
            local icons = {
              [vim.diagnostic.severity.ERROR] = " ",
              [vim.diagnostic.severity.WARN] = " ",
              [vim.diagnostic.severity.INFO] = " ",
              [vim.diagnostic.severity.HINT] = " ",
            }
            local max_width = 80
            local message = diagnostic.message:gsub("\n", " ")
            if #message > max_width then
              message = message:sub(1, max_width - 3) .. "..."
            end
            return icons[diagnostic.severity] .. message
          end,
        },
        float = { source = "always" },
        signs = true,
        underline = true,
        update_in_insert = false,
      })

      -- Keymaps
      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
    end,
  },
}

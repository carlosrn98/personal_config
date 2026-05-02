return {
  {
    'neovim/nvim-lspconfig',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      -- nvim-lspconfig ships per-server defaults (cmd, filetypes, root_markers)
      -- via runtimepath at `lsp/<name>.lua`; we layer settings on top and opt-in
      -- with vim.lsp.enable. See `:h lspconfig-nvim-0.11`.
      vim.lsp.config('gopls', {
        settings = {
          gopls = {
            gofumpt = true,
            staticcheck = true,
            analyses = {
              unusedparams = true,
              unusedwrite = true,
            },
            hints = {
              assignVariableTypes = true,
              compositeLiteralFields = true,
              constantValues = true,
              functionTypeParameters = true,
              parameterNames = true,
              rangeVariableTypes = true,
            },
          },
        },
      })

      vim.lsp.enable('gopls')

      vim.api.nvim_create_autocmd('LspAttach', {
        desc = 'LSP keymaps and autocomplete',
        callback = function(args)
          local buf = args.buf
          local map = function(keys, fn, desc)
            vim.keymap.set('n', keys, fn, { buffer = buf, desc = 'LSP: ' .. desc })
          end
          map('grn', vim.lsp.buf.rename, 'rename')
          map('gra', vim.lsp.buf.code_action, 'code action')
          map('grr', vim.lsp.buf.references, 'references')
          map('gri', vim.lsp.buf.implementation, 'implementation')
          map('grd', vim.lsp.buf.definition, 'definition')
          map('grD', vim.lsp.buf.declaration, 'declaration')
          map('K', vim.lsp.buf.hover, 'hover')
          -- Moved from <leader>f to <leader>cf to avoid conflict with telescope <leader>ff/fb/fg
          map('<leader>cf', function() vim.lsp.buf.format({ async = true }) end, 'format')

          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if client and client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client.id, buf, { autotrigger = true })
          end
        end,
      })

      -- Format Go files on save (gopls runs goimports + gofumpt)
      vim.api.nvim_create_autocmd('BufWritePre', {
        pattern = '*.go',
        callback = function()
          local params = vim.lsp.util.make_range_params(0, 'utf-8')
          params.context = { only = { 'source.organizeImports' } }
          local result = vim.lsp.buf_request_sync(0, 'textDocument/codeAction', params, 1000)
          for _, res in pairs(result or {}) do
            for _, action in pairs(res.result or {}) do
              if action.edit then
                vim.lsp.util.apply_workspace_edit(action.edit, 'utf-8')
              end
            end
          end
          vim.lsp.buf.format({ async = false })
        end,
      })
    end,
  },
}

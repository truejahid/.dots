return {
  'neovim/nvim-lspconfig',
  config = function()
    vim.lsp.config('lua_ls', {
      settings = {
        Lua = {
          diagnostics = { globals = { 'vim' } },
        },
      },
    })

    vim.lsp.enable({
      'bashls',
      'clangd',
      'cssls',
      'html',
      'jsonls',
      'lua_ls',
      'marksman',
      'pyright',
      'ruff',
      'tombi',
    })

    vim.api.nvim_create_autocmd('LspAttach', {
      callback = function(args)
        local buf = args.buf
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = buf, desc = 'Goto Definition' })
        vim.keymap.set('n', '<leader>f', vim.lsp.buf.format, { buffer = buf, desc = 'Format buffer' })
      end,
    })

    vim.diagnostic.config({
      virtual_text = true,
      severity_sort = true,
    })
  end,
}

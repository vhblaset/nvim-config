local o = vim.o
o.number = true
o.signcolumn = "yes"
o.expandtab = true
o.shiftwidth = 4
o.completeopt = "menuone,noselect,fuzzy"

vim.lsp.config('clangd', {
  cmd = { 'clangd' },
  filetypes = { 'c', 'cpp' },
  root_markers = { 'compile_commands.json', '.git', 'Makefile' },
})

vim.lsp.config('pyright', {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = { '.git', 'pyproject.toml', 'setup.py' },
  settings = { python = { analysis = { diagnosticMode = 'openFilesOnly' } } },
})

vim.lsp.enable({ 'clangd', 'pyright' })

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = ev.buf })
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, { buffer = ev.buf })
  end,
})

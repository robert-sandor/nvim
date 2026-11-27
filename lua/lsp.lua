-- Advertise completion capabilities to all servers
vim.lsp.config('*', { capabilities = MiniCompletion.get_lsp_capabilities() })

-- Lua
vim.lsp.enable('lua_ls')
vim.lsp.enable('stylua')
-- Ansible
vim.lsp.enable('ansiblels')
-- Python
vim.lsp.enable('pyright')
-- YAML
vim.lsp.enable('yamlls')
-- TOML
vim.lsp.enable('tombi')

-- Autocommand on lsp attached
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('custom-lsp-attach', { clear = true }),
  callback = function(event)
    -- small helper function
    local map = function(keys, func, desc, mode)
      mode = mode or 'n'
      vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = desc })
    end

    map('<leader>r', vim.lsp.buf.rename, '[R]ename symbol')
    map('<leader>a', vim.lsp.buf.code_action, 'Perform Code [A]ction', { 'n', 'x' })

    -- WARN: This is not Goto Definition, this is Goto Declaration.
    --  For example, in C this would take you to the header.
    map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

    -- Highlights the references of the word under the cursor
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method('textDocument/documentHighlight', event.buf) then
      local highlight_augroup = vim.api.nvim_create_augroup('custom-lsp-highlight', { clear = false })
      vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.document_highlight,
      })

      vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.clear_references,
      })

      vim.api.nvim_create_autocmd('LspDetach', {
        group = vim.api.nvim_create_augroup('custom-lsp-detach', { clear = true }),
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds({ group = 'custom-lsp-highlight', buffer = event2.buf })
        end,
      })
    end
  end,
})

vim.filetype.add({
  pattern = {
    -- Match both .yml and .yaml variants for docker-compose files
    ['docker-compose%.ya?ml'] = 'yaml.docker-compose',
    ['compose%.ya?ml'] = 'yaml.docker-compose',
  },
})

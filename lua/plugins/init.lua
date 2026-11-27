local function gh(repo) return 'https://github.com/' .. repo end

-- Needed by chezmoi.vim
vim.g['chezmoi#use_tmp_buffer'] = true

-- Post-install/update hooks. Must be defined before vim.pack.add(), which
-- installs missing plugins and fires PackChanged right away.
vim.api.nvim_create_autocmd('PackChanged', {
  group = vim.api.nvim_create_augroup('custom-pack-changed', { clear = true }),
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if kind ~= 'install' and kind ~= 'update' then return end

    -- Update treesitter parsers (needs the tree-sitter CLI)
    if name == 'nvim-treesitter' and vim.fn.executable('tree-sitter') == 1 then
      if not ev.data.active then vim.cmd.packadd('nvim-treesitter') end
      vim.cmd('TSUpdate')
    end
  end,
})

vim.pack.add({
  { src = gh('catppuccin/nvim'), name = 'catppuccin' },
  gh('nvim-mini/mini.nvim'),
  gh('folke/snacks.nvim'),
  gh('neovim/nvim-lspconfig'),
  gh('stevearc/conform.nvim'),
  gh('mfussenegger/nvim-lint'),
  { src = gh('nvim-treesitter/nvim-treesitter'), version = 'main' },
  gh('mfussenegger/nvim-ansible'), -- Specific to Ansible
  gh('b0o/SchemaStore.nvim'),
  gh('alker0/chezmoi.vim'),
})

require('plugins.catppuccin')
require('plugins.mini')
require('plugins.snacks')
require('plugins.treesitter')
require('plugins.conform')
require('plugins.lint')

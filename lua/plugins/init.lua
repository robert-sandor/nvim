local function gh(repo) return 'https://github.com/' .. repo end

-- Needed by chezmoi.vim
vim.g['chezmoi#use_tmp_buffer'] = true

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

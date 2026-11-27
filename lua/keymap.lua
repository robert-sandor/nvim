-- Set leader
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Clear highlights on escape
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Copy and paste from system clipboard
vim.keymap.set({ 'n', 'x' }, '<leader>y', '"+y', { desc = '[Y]ank to system clipboard' })
vim.keymap.set('n', '<leader>p', '"+p', { desc = '[P]aste from system clipboard' })
vim.keymap.set('x', '<leader>p', '"+P', { desc = '[P]aste from system clipboard' })

-- Open diagnostics
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Move easier between splits
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Built-in undotree (Neovim 0.12), loaded on first use
vim.keymap.set('n', '<leader>u', function()
  vim.cmd.packadd('nvim.undotree')
  require('undotree').open()
end, { desc = 'Toggle [U]ndotree' })

-- Restart Neovim in place
vim.keymap.set('n', '<leader>R', '<cmd>restart<CR>', { desc = '[R]estart Neovim' })

-- Join lines without moving the cursor
vim.keymap.set('n', 'J', 'mzJ`z', { desc = 'Join lines, keep cursor' })

-- Keep the cursor centered when scrolling and jumping between search matches
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Scroll down, centered' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Scroll up, centered' })
vim.keymap.set('n', 'n', 'nzzzv', { desc = 'Next search match, centered' })
vim.keymap.set('n', 'N', 'Nzzzv', { desc = 'Previous search match, centered' })

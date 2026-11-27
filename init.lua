require('vim._core.ui2').enable({}) -- Experimental: Enables new UI
vim.loader.enable() -- Experimental: Enables compiled lua module loading for faster startup

require('options')
require('keymap')
require('autocmds')
require('commands')
require('plugins')
require('lsp')

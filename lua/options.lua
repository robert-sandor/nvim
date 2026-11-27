-- Enable number column and relative number
vim.o.number = true
vim.o.relativenumber = true

-- Disable showing the mode, statusbard will show it
vim.o.showmode = false

-- Indent wrapped lines
vim.o.breakindent = true

-- Default indentation: 4 spaces (ftplugins and .editorconfig can override)
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

-- Persist undo history
vim.o.undofile = true

-- Case-insensitive smart search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Always keep space for sign column
vim.o.signcolumn = 'yes'

-- Decrease update time
vim.o.updatetime = 250

-- Decrease mapped sequence wait time
vim.o.timeoutlen = 300

-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

-- Display some whitespace characters - see ':help listchars'
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Live preview substitutions
vim.o.inccommand = 'split'

-- Highlights the line the cursor is on
vim.o.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 10

-- Ask to save unsaved files on quit
vim.o.confirm = true

-- Don't show ins-completion messages like "match 1 of 5"
vim.opt.shortmess:append('c')

-- Set default floating window borders
vim.o.winborder = 'rounded'

-- Completion popup menu
vim.o.completeopt = 'menuone,noinsert,fuzzy' -- preselect first item without inserting it
vim.o.pumborder = 'rounded' -- bordered popup menu
vim.o.completeitemalign = 'kind,abbr,menu' -- icon first, then label and detail
vim.o.pumheight = 12 -- max visible items
vim.o.pummaxwidth = 60 -- keep long signatures from stretching the menu

-- Configure diagnostics
vim.diagnostic.config({
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },
  virtual_text = true,

  -- Open a floating window with the error on jump
  jump = {
    on_jump = function(_, bufnr) vim.diagnostic.open_float({ bufnr = bufnr, scope = 'cursor', focus = false }) end,
  },
})

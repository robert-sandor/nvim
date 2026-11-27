-- Icons
local MiniIcons = require('mini.icons')
MiniIcons.setup()
MiniIcons.tweak_lsp_kind('replace') -- show only the icon as completion kind

-- Statusline
local statusline = require('mini.statusline')
statusline.setup({})
statusline.section_location = function() return '%2l:%-2v' end

-- Additional textobjects
require('mini.ai').setup()

-- Surround
require('mini.surround').setup()

-- Easily move selection up/down
require('mini.move').setup()

-- Completion (LSP with fuzzy matching, buffer keywords as fallback)
local MiniCompletion = require('mini.completion')
MiniCompletion.setup({
  delay = { completion = 50, info = 50, signature = 50 },
  window = {
    info = { border = 'rounded', width = 60 },
    signature = { border = 'rounded' },
  },
})

-- <CR> accepts the selected completion item, otherwise inserts a newline
vim.keymap.set('i', '<CR>', function()
  if vim.fn.pumvisible() == 1 and vim.fn.complete_info({ 'selected' }).selected ~= -1 then return '<C-y>' end
  return '<CR>'
end, { expr = true, desc = 'Accept completion or newline' })

-- Advertise completion capabilities to all servers
vim.lsp.config('*', { capabilities = MiniCompletion.get_lsp_capabilities() })

-- Command line autocompletion (autocorrect off: don't rewrite typed commands)
require('mini.cmdline').setup({ autocorrect = { enable = false } })

-- Notify
require('mini.notify').setup({
  -- Show only the message, without level and time
  content = { format = function(notif) return notif.msg end },
})

-- Git
require('mini.diff').setup()
require('mini.git').setup()

-- Picker (mini.extra adds more pickers, e.g. diagnostic and keymaps)
require('mini.pick').setup()
require('mini.extra').setup()

vim.keymap.set('n', '<leader>f', '<cmd>Pick files<CR>', { desc = 'Open [F]ile picker' })
vim.keymap.set('n', '<leader>b', '<cmd>Pick buffers<CR>', { desc = 'Open [B]uffer picker' })
vim.keymap.set('n', '<leader>/', '<cmd>Pick grep_live<CR>', { desc = '[/] Global search in workspace' })
vim.keymap.set('n', '<leader>w', "<cmd>Pick grep pattern='<cword>'<CR>", { desc = 'Search [W]ord under cursor' })
vim.keymap.set('n', '<leader>h', '<cmd>Pick help<CR>', { desc = 'Search [H]elp' })
vim.keymap.set('n', '<leader>k', '<cmd>Pick keymaps<CR>', { desc = 'Search [K]eymaps' })
vim.keymap.set('n', '<leader>x', '<cmd>Pick diagnostic<CR>', { desc = 'Search diagnostics' })

-- File manager
require('mini.files').setup({
  windows = {
    max_number = 3,
    preview = true,
    width_preview = 50,
  },
})

local function toggle_minifiles()
  local minifiles = require('mini.files')
  if minifiles.close() == nil then minifiles.open(vim.api.nvim_buf_get_name(0), false) end
end

vim.keymap.set('n', '<leader>e', toggle_minifiles, { desc = '[E]xplore files' })

-- Clues
local miniclue = require('mini.clue')
miniclue.setup({
  window = {
    delay = 100,
    config = { width = 'auto' },
  },
  -- This just uses the recommended defaults so far
  triggers = {
    -- Leader triggers
    { mode = { 'n', 'x' }, keys = '<Leader>' },
    -- `[` and `]` keys
    { mode = 'n', keys = '[' },
    { mode = 'n', keys = ']' },
    -- Built-in completion
    { mode = 'i', keys = '<C-x>' },
    -- `g` key
    { mode = { 'n', 'x' }, keys = 'g' },
    -- Marks
    { mode = { 'n', 'x' }, keys = "'" },
    { mode = { 'n', 'x' }, keys = '`' },
    -- Registers
    { mode = { 'n', 'x' }, keys = '"' },
    { mode = { 'i', 'c' }, keys = '<C-r>' },
    -- Window commands
    { mode = 'n', keys = '<C-w>' },
    -- `z` key
    { mode = { 'n', 'x' }, keys = 'z' },
  },
  clues = {
    -- Enhance this by adding descriptions for <Leader> mapping groups
    miniclue.gen_clues.square_brackets(),
    miniclue.gen_clues.builtin_completion(),
    miniclue.gen_clues.g(),
    miniclue.gen_clues.marks(),
    miniclue.gen_clues.registers(),
    miniclue.gen_clues.windows(),
    miniclue.gen_clues.z(),
  },
})

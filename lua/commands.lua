-- vim.pack user commands (built-in from Neovim 0.13)
-- Complete installed plugin names matching what was typed so far
local function plugin_names(arglead)
  local names = vim.tbl_map(function(p) return p.spec.name end, vim.pack.get())
  return vim.tbl_filter(function(name) return vim.startswith(name, arglead) end, names)
end

vim.api.nvim_create_user_command(
  'PackAdd',
  function(opts) vim.pack.add(opts.fargs) end,
  { nargs = '+', desc = 'Add plugins (:PackAdd https://github.com/user/repo ...)' }
)

vim.api.nvim_create_user_command(
  'PackDel',
  function(opts) vim.pack.del(opts.fargs) end,
  { nargs = '+', complete = plugin_names, desc = 'Delete plugins by name' }
)

vim.api.nvim_create_user_command('PackUpdate', function(opts)
  -- No arguments updates every plugin
  vim.pack.update(#opts.fargs > 0 and opts.fargs or nil)
end, { nargs = '*', complete = plugin_names, desc = 'Update all or the named plugins' })

vim.api.nvim_create_user_command('PackClean', function()
  -- Plugins on disk that the config no longer adds with vim.pack.add()
  local unused = vim
    .iter(vim.pack.get(nil, { info = false }))
    :filter(function(p) return not p.active end)
    :map(function(p) return p.spec.name end)
    :totable()

  if #unused == 0 then return vim.notify('PackClean: no unused plugins') end

  local msg = 'Delete unused plugins?\n' .. table.concat(unused, '\n')
  if vim.fn.confirm(msg, '&Yes\n&No', 2) == 1 then vim.pack.del(unused) end
end, { desc = 'Delete installed plugins that are not in the config' })

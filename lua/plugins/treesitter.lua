local ts = require('nvim-treesitter')

-- Installing parsers needs the tree-sitter CLI and a C compiler. Without them only already installed and bundled parsers are used.
local can_install = vim.fn.executable('tree-sitter') == 1
  and (vim.fn.executable('cc') == 1 or vim.fn.executable('gcc') == 1 or vim.fn.executable('clang') == 1)

if can_install then
  ts.install({ 'bash', 'diff', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' })
end

local function ts_try_attach(buf, language)
  -- Exit quietly if the parser is missing or fails to start
  if not pcall(vim.treesitter.start, buf, language) then return end

  -- Enable TS-based indentation
  if vim.treesitter.query.get(language, 'indents') ~= nil then
    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end
end

local available_parsers -- computed on first need
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('custom-treesitter', { clear = true }),
  callback = function(args)
    local buf, language = args.buf, vim.treesitter.language.get_lang(args.match)
    if not language then return end

    -- Parser already available (installed or bundled with Neovim)
    local ok, added = pcall(vim.treesitter.language.add, language)
    if ok and added then
      ts_try_attach(buf, language)
      return
    end

    -- Otherwise install it if possible, then attach
    if not can_install then return end
    available_parsers = available_parsers or ts.get_available()
    if vim.tbl_contains(available_parsers, language) then
      ts.install(language):await(function() ts_try_attach(buf, language) end)
    end
  end,
})

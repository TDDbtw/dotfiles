-- Setup nvim-treesitter
local ts = require('nvim-treesitter')
ts.setup({})

-- Ensure standard parsers are installed
local parsers = {
  "vim", "vimdoc", "query", "lua",
  "typescript", "javascript", "tsx",
  "html", "css", "markdown", "markdown_inline",
  "json", "bash", "python", "pug"
}

pcall(function()
  ts.install(parsers)
end)

-- Enable treesitter highlighting and indentation natively
vim.api.nvim_create_autocmd('FileType', {
  pattern = '*',
  callback = function()
    pcall(vim.treesitter.start)
    pcall(function()
      vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end)
  end,
})

-- Remap built-in incremental selection keys to match old treesitter keymaps
vim.keymap.set('n', '<CR>', 'van', { remap = true, silent = true, desc = 'Init/expand selection' })
vim.keymap.set('x', '<CR>', 'an', { remap = true, silent = true, desc = 'Expand selection' })
vim.keymap.set('x', '<BS>', 'in', { remap = true, silent = true, desc = 'Shrink selection' })

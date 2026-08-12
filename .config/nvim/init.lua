require("jay")

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'python', 'lua', 'c', 'cpp' },
  callback = function() vim.treesitter.start() end,
})

require('lualine').setup {
    options = { theme = 'dracula' }
}

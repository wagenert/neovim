vim.pack.add {
  {src = 'https://github.com/voldikss/vim-floaterm'}
}

vim.g.floaterm_shell = "pwsh.exe"
vim.keymap.set('n', '<leader>t', ':FloatermNew<CR>', { desc = 'New floating terminal'})

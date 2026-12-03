-- [[ Colorschemes ]]
-- tokyonight is the default; catppuccin, github and iceberg are available
-- through <leader>uc (picker) or the <leader>u* shortcuts in keymaps.lua.

-- Personal highlight tweaks, re-applied after every colorscheme switch
vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('user-colorscheme', { clear = true }),
  callback = function()
    vim.api.nvim_set_hl(0, 'Comment', { fg = '#a883a5', italic = true })
    vim.api.nvim_set_hl(0, 'WinSeparator', { fg = '#ff0000' })
  end,
})

vim.o.laststatus = 3 -- one global statusline; the red separators mark the splits
vim.cmd.colorscheme 'tokyonight-night'

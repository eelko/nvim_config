-- [[ Completion: built in, no plugins ]]
-- Language-server completion comes from vim.lsp.completion (switched on per
-- buffer in lsp.lua) and its snippets expand with vim.snippet. Without a
-- language server: <C-Space> or <C-n> completes words from open buffers and
-- <C-x><C-f> completes file paths. See `:help lsp-completion` and `:help ins-completion`.

-- menuone: show the menu for a single match too; noselect: <CR> stays a newline;
-- popup: documentation next to the menu; fuzzy: match letters in order, not only prefixes
vim.opt.completeopt = { 'menuone', 'noselect', 'popup', 'fuzzy' }

local function pum_visible()
  return vim.fn.pumvisible() == 1
end

-- Select next / previous item
vim.keymap.set('i', '<C-j>', function()
  return pum_visible() and '<C-n>' or '<C-j>'
end, { expr = true, desc = 'Next completion item' })
vim.keymap.set('i', '<C-k>', function()
  return pum_visible() and '<C-p>' or '<C-k>'
end, { expr = true, desc = 'Previous completion item' })

-- <Tab>/<S-Tab> select items when the menu is open, otherwise jump between
-- snippet placeholders (what Neovim's default <Tab> mapping does)
vim.keymap.set({ 'i', 's' }, '<Tab>', function()
  if pum_visible() then
    return '<C-n>'
  elseif vim.snippet.active { direction = 1 } then
    return '<Cmd>lua vim.snippet.jump(1)<CR>'
  end
  return '<Tab>'
end, { expr = true, desc = 'Next completion item / snippet placeholder' })
vim.keymap.set({ 'i', 's' }, '<S-Tab>', function()
  if pum_visible() then
    return '<C-p>'
  elseif vim.snippet.active { direction = -1 } then
    return '<Cmd>lua vim.snippet.jump(-1)<CR>'
  end
  return '<S-Tab>'
end, { expr = true, desc = 'Previous completion item / snippet placeholder' })

-- Accept the completion; takes the first item when none is selected yet
local function accept(fallback)
  return function()
    if not pum_visible() then
      return fallback
    end
    return vim.fn.complete_info({ 'selected' }).selected == -1 and '<C-n><C-y>' or '<C-y>'
  end
end
vim.keymap.set('i', '<C-y>', accept '<C-y>', { expr = true, desc = 'Accept completion' })
vim.keymap.set('i', '<C-CR>', accept '<C-CR>', { expr = true, desc = 'Accept completion' })

-- Open the completion menu manually
vim.keymap.set('i', '<C-Space>', function()
  if #vim.lsp.get_clients { bufnr = 0, method = 'textDocument/completion' } > 0 then
    vim.lsp.completion.get()
  else
    vim.api.nvim_feedkeys(vim.keycode '<C-x><C-n>', 'n', false)
  end
end, { desc = 'Open completion menu' })

-- Jump forward / backward between snippet placeholders
vim.keymap.set({ 'i', 's' }, '<C-l>', function()
  return vim.snippet.active { direction = 1 } and '<Cmd>lua vim.snippet.jump(1)<CR>' or '<C-l>'
end, { expr = true, desc = 'Next snippet placeholder' })
vim.keymap.set({ 'i', 's' }, '<C-h>', function()
  return vim.snippet.active { direction = -1 } and '<Cmd>lua vim.snippet.jump(-1)<CR>' or '<C-h>'
end, { expr = true, desc = 'Previous snippet placeholder' })

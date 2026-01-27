vim.g.copilot_no_tab_map = true
vim.keymap.set('i', '<m-a>', 'copilot#Accept("\\<cr>")', { expr = true, replace_keycodes = false })
vim.keymap.set('i', '<m-c>', '<Plug>(copilot-dismiss)')
vim.keymap.set('i', '<m-n>', '<Plug>(copilot-next)')
vim.keymap.set('i', '<m-p>', '<Plug>(copilot-previous)')
vim.keymap.set('i', '<m-s>', '<Plug>(copilot-suggest)')
vim.keymap.set('i', '<m-w>', '<Plug>(copilot-accept-word)')
vim.keymap.set('i', '<m-l>', '<Plug>(copilot-accept-line)')
vim.keymap.set('n', '<leader>ce', function() vim.g.copilot_enabled = not vim.g.copilot_enabled end)
vim.keymap.set('n', '<leader>cp', function() vim.cmd.Copilot('panel') end)
vim.g.copilot_enabled = false

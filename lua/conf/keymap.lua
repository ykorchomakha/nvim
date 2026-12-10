-- set up leader key
vim.g.mapleader = " "

-- don't override default register on paste
-- vim.api.nvim_set_keymap('v', 'p', '"_dP', { noremap = true })

-- keymap
local keys = {
    -- general
    ['quit'] = '<leader>qq',

    -- navigation
    ['file_explorer'] = '<leader>op',
    ['find_files'] = '<leader>pf',
    ['buffers'] = '<leader><leader>',
    ['live_grep'] = '<leader>/',

    -- windows
    ['window_up'] = '<leader>wk',
    ['window_down'] = '<leader>wj',
    ['window_left'] = '<leader>wh',
    ['window_right'] = '<leader>wl',
    ['next_window'] = '<leader>ww',
    ['close_window'] = '<leader>wq',
    ['horizontal_split'] = '<leader>ws',
    ['vertical_split'] = '<leader>wv',

    -- buffers
    ['buffer_delete'] = '<leader>bk',
    ['buffer_delete_others'] = '<leader>bo',

    -- files
    ['save_file'] = '<leader>ff',
    ['save_all_files'] = '<leader>fs',

    -- harpoon
    ['harpoon_add'] = '<leader>hh',
    ['harpoon_remove'] = '<leader>hr',
    ['harpoon_quick_menu'] = '<leader>hm',
    ['harpoon_telescope'] = '<leader>ht',
    ['harpoon_next'] = '<leader>hn',
    ['harpoon_previous'] = '<leader>hp',
    ['harpoon_file_1'] = '<leader>ha',
    ['harpoon_file_2'] = '<leader>hs',
    ['harpoon_file_3'] = '<leader>hd',
    ['harpoon_file_4'] = '<leader>hf',

    -- LSP
    ['find_workspace_symbols'] = '<leader>cj',
    ['find_references'] = 'gD',
    ['format_code'] = '<leader>cf',
    ['code_action'] = '<leader>ca',
    ['diagnostic_float'] = '<leader>cd',

    -- debugger
    ['debug_toggle_ui'] = '<leader>du',
    ['debug_toggle_breakpoint'] = '<leader>db',
    ['debug_continue'] = '<leader>dc',
    ['debug_step_into'] = '<leader>di',
    ['debug_step_over'] = '<leader>do',

    -- tests
    ['test_nearest'] = '<leader>tr',

    -- git
    ['git'] = '<leader>gg',
    ['git_pull'] = '<leader>gp',
    ['git_push'] = '<leader>gP',
    ['git_branch'] = '<leader>gb',
    ['git_new_branch'] = '<leader>gn',

    -- misc
    ['terminal'] = '<leader>ot',
}

vim.keymap.set('n', keys['quit'], ":qa<CR>")

vim.keymap.set('n', keys['window_up'], '<C-w>k')
vim.keymap.set('n', keys['window_down'], '<C-w>j')
vim.keymap.set('n', keys['window_left'], '<C-w>h')
vim.keymap.set('n', keys['window_right'], '<C-w>l')
vim.keymap.set('n', keys['next_window'], '<C-w><C-w>')
vim.keymap.set('n', keys['close_window'], ':q<CR>')
vim.keymap.set('n', keys['horizontal_split'], ':split<CR><C-w>j')
vim.keymap.set('n', keys['vertical_split'], ':vsplit<CR><C-w>l')

vim.keymap.set('n', keys['buffer_delete'], ':bdelete<CR>')
vim.keymap.set('n', keys['buffer_delete_others'], ':%bd|e#|bd#<CR>')

vim.keymap.set('n', keys['save_file'], ':w<CR>')
vim.keymap.set('n', keys['save_all_files'], ':wa<CR>')

vim.keymap.set('n', keys['terminal'], ':botright sp<CR>:terminal<CR>')

vim.keymap.set('n', keys['git'], ':Git<CR>')
vim.keymap.set('n', keys['git_pull'], ':Git pull<CR>')
vim.keymap.set('n', keys['git_push'], ':Git push<CR>')
vim.keymap.set('n', keys['git_branch'], ':Telescope git_branches<CR>')
vim.keymap.set('n', keys['git_new_branch'], ':Git checkout -b ')

vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { noremap = true })
vim.keymap.set('t', '<C-[', [[<C-\><C-n>]], { noremap = true })

return keys

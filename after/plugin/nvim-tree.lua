-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local HEIGHT_RATIO = 1.0 -- You can change this
local WIDTH_RATIO = 1.0  -- You can change this too

local last_win = nil

local function open_tree()
    last_win = vim.api.nvim_get_current_win()
    require("nvim-tree.api").tree.open()
end

require('nvim-tree').setup({
    view = {
        float = {
            enable = true,
            open_win_config = function()
                local screen_w = vim.opt.columns:get()
                local screen_h = vim.opt.lines:get() - vim.opt.cmdheight:get()
                local window_w = screen_w * WIDTH_RATIO
                local window_h = screen_h * HEIGHT_RATIO
                local window_w_int = math.floor(window_w)
                local window_h_int = math.floor(window_h)
                local center_x = (screen_w - window_w) / 2
                local center_y = ((vim.opt.lines:get() - window_h) / 2)
                    - vim.opt.cmdheight:get()
                return {
                    border = 'rounded',
                    relative = 'editor',
                    row = center_y,
                    col = center_x,
                    width = window_w_int,
                    height = window_h_int,
                }
            end,
        },
        width = function()
            return math.floor(vim.opt.columns:get() * WIDTH_RATIO)
        end,
    },
    renderer = { group_empty = true, },
    filters = { dotfiles = true, },
    update_focused_file = { enable = true, update_root = true },
    on_attach = function(bufnr)
        local api = require("nvim-tree.api")

        -- restore ALL default mappings
        api.config.mappings.default_on_attach(bufnr)

        local function open_file()
            local node = api.tree.get_node_under_cursor()

            if node.type == "file" then
                -- go back to previous window
                if last_win and vim.api.nvim_win_is_valid(last_win) then
                    vim.api.nvim_set_current_win(last_win)
                end

                -- open file there
                vim.cmd("edit " .. vim.fn.fnameescape(node.absolute_path))

                -- close the tree
                api.tree.close()
            else
                api.node.open.edit()
            end
        end
        local function close_tree()
            api.tree.close()
        end

        -- ESC closes the tree (float-safe)
        vim.keymap.set("n", "<Esc>", close_tree, { buffer = bufnr, nowait = true })

        vim.keymap.set("n", "<CR>", open_file, { buffer = bufnr })
        vim.keymap.set("n", "o", open_file, { buffer = bufnr })
    end
})

local api = require("nvim-tree.api")

-- automatically open file upon creation
api.events.subscribe(api.events.Event.FileCreated, function(file)
    vim.cmd("edit " .. file.fname)
end)

local keymap = require('conf.keymap')
vim.keymap.set('n', keymap['file_explorer'], open_tree, {})

local harpoon = require("harpoon")

harpoon:setup()

local keymap = require("conf.keymap")

-- basic telescope configuration
local conf = require("telescope.config").values
local function toggle_telescope(harpoon_files)
    local file_paths = {}
    for _, item in ipairs(harpoon_files.items) do
        table.insert(file_paths, item.value)
    end

    require("telescope.pickers").new({}, {
        prompt_title = "Harpoon",
        finder = require("telescope.finders").new_table({
            results = file_paths,
        }),
        previewer = conf.file_previewer({}),
        sorter = conf.generic_sorter({}),
    }):find()
end

vim.keymap.set("n", keymap['harpoon_add'], function() harpoon:list():add() end)
vim.keymap.set("n", keymap['harpoon_quick_menu'], function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)
vim.keymap.set("n", keymap['harpoon_telescope'], function() toggle_telescope(harpoon:list()) end)
vim.keymap.set("n", keymap['harpoon_previous'], function() harpoon:list():prev({ ui_nav_wrap = true }) end)
vim.keymap.set("n", keymap['harpoon_next'], function() harpoon:list():next({ ui_nav_wrap = true }) end)
vim.keymap.set("n", keymap['harpoon_file_1'], function() harpoon:list():select(1) end)
vim.keymap.set("n", keymap['harpoon_file_2'], function() harpoon:list():select(2) end)
vim.keymap.set("n", keymap['harpoon_file_3'], function() harpoon:list():select(3) end)
vim.keymap.set("n", keymap['harpoon_file_4'], function() harpoon:list():select(4) end)

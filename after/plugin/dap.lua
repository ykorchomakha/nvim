local dap = require('dap')

dap.adapters.codelldb = {
    type = 'server',
    host = '127.0.0.1',
    port = '13000',
    executable = {
        command = 'codelldb',
        args = { '--port', '13000' }
    }
}

dap.adapters["pwa-node"] = {
    type = "server",
    host = "localhost",
    port = "${port}",
    executable = {
        command = "node",
        args = {
            vim.fn.stdpath('data') .. '/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js',
            "${port}"
        },
    },
}

dap.configurations.typescript = {
    {
        type = "pwa-node",
        request = "attach",
        name = "Attach Nx",
        port = 9229,
        cwd = "${workspaceFolder}",
        sourceMaps = true,
        outFiles = { "${workspaceFolder}/dist/apps/**/*.js" },
        resolveSourceMapLocations = {
            "${workspaceFolder}/**",
            "!**/node_modules/**"
        },
    },
}

dap.configurations.c = {
    {
        name = 'Debug C',
        type = 'codelldb',
        request = 'launch',
        program = function()
            return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
        end,
        cwd = '${workspaceFolder}',
        terminal = 'integrated'
    }
}

dap.configurations.cpp = dap.configurations.c

dap.configurations.rust = {
    {
        type = 'codelldb',
        request = 'launch',
        program = function()
            return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
        end,
        cwd = '${workspaceFolder}',
        terminal = 'integrated',
        sourceLanguages = { 'rust' }
    }
}

local keymap = require('conf.keymap')
vim.keymap.set('n', keymap['debug_toggle_breakpoint'], dap.toggle_breakpoint, {})
vim.keymap.set('n', keymap['debug_continue'], dap.continue, {})
vim.keymap.set('n', keymap['debug_step_into'], dap.step_into, {})
vim.keymap.set('n', keymap['debug_step_over'], dap.step_over, {})

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'hurl' },
  callback = function() vim.treesitter.start() end,
})

vim.keymap.set("n", "<leader>rr", ":HurlRunnerAt<CR>", { buffer = true })

-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local keymap = vim.keymap
-- local options = { noremap = false, silent = true }

keymap.set({ "n", "v" }, "<leader>a", "ggVG")

vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { remap = true, desc = "yank to clipboard" })

vim.keymap.set("n", "<leader>p", '"+p', { desc = "Paste front from clipboard" })
vim.keymap.set("n", "<leader>P", '"+P', { desc = "Paste back from clipboard" })
vim.keymap.set("v", "<leader>p", '"+p', { desc = "Paste from clipboard" })

vim.keymap.set({ "n", "v" }, "<leader>d", '"+d', { remap = true, desc = "Cut to clipboard" })

vim.keymap.set("n", "gl", function()
  vim.diagnostic.open_float(nil, { focusable = false })
end, { desc = "Show diagnostics in a floating window" })

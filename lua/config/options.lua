-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt
vim.g.mapleader = " "

-- Remaping LazyVim motion for yank to use classic vim motions
opt.clipboard = ""

opt.hlsearch = true
opt.ruler = true
opt.ai = true
opt.encoding = "utf-8"
opt.backup = false
opt.termguicolors = true
opt.number = true
opt.autoindent = true
opt.smartindent = true
opt.wrap = true
opt.tabstop = 4
opt.softtabstop = 4
opt.expandtab = true
opt.ignorecase = true
opt.title = true
opt.cursorline = true
opt.shell = "zsh"
opt.mouse = "a"
opt.ignorecase = true
opt.shiftwidth = 4

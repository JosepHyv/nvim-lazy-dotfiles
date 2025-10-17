return {
  "sainnhe/sonokai",
  priority = 1000,
  config = function()
    vim.g.sonokai_enable_italic = "1"
    vim.g.sonokai_transparent_background = "1"
    vim.g.sonokai_float_style = "dim"
    vim.g.sonokai_style = "andromeda"
    vim.g.sonokai_better_performance = 1
    -- vim.g.sonokai_style = "shusia"
    vim.cmd.colorscheme("sonokai")
    -- vim.cmd([[highlight StatusLine guibg=NONE gui=bold]])
    vim.cmd([[highlight CursorLineNr guifg=#fafa07 gui=bold]])
    -- vim.api.nvim_set_hl(0, "CursorLine", { bg = "NONE" })
    -- vim.cmd([[highlight LineNr guifg=#999999]])
    -- vim.cmd([[highlight Comment gui=bold ctermbg=10 guifg=LightGreen]])
    -- vim.cmd("highlight BufferLineFill guibg=NONE")
    -- vim.cmd("highlight BufferLineBackground guibg=NONE")
    -- vim.cmd("highlight BufferLineTabSelected guibg=NONE")
    -- vim.cmd("highlight BufferLineTab guibg=NONE")
    -- vim.cmd("highlight BufferLineTabClose guibg=NONE")
    -- vim.cmd("highlight BufferLineSeparator guibg=NONE")
    -- vim.cmd("highlight BufferLineSeparatorSelected guibg=NONE")
  end,
}

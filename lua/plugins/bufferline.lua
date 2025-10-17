if true then
  return {}
end
return {
  "akinsho/bufferline.nvim",
  dependencies = { "sainnhe/sonokai" },
  opts = function()
    local bufferline = require("bufferline")
    return {
      options = {
        mode = "buffers",
        -- style_preset = bufferline.style_preset.minimal,
        style_preset = {
          bufferline.style_preset.no_italic,
          bufferline.style_preset.no_bold,
        },
        separator_style = "padded_slant",
        always_show_bufferline = false,
      },
    }
  end,

  -- config = function(_, opts)
  --   -- Primero, aplicamos las 'opts' de arriba
  --   require("bufferline").setup(opts)
  --
  --   -- Ahora, creamos el autocmd robusto que encontramos
  --   -- (usando un augroup para que no se duplique)
  --   vim.cmd([[
  --     augroup BufferlineTransparent
  --       autocmd!
  --       autocmd ColorScheme * highlight BufferLineFill guibg=NONE
  --       autocmd ColorScheme * highlight BufferLineBackground guibg=NONE
  --       autocmd ColorScheme * highlight BufferLineTabSelected guibg=NONE
  --       autocmd ColorScheme * highlight BufferLineTab guibg=NONE
  --       autocmd ColorScheme * highlight BufferLineTabClose guibg=NONE
  --       autocmd ColorScheme * highlight BufferLineSeparator guibg=NONE
  --       autocmd ColorScheme * highlight BufferLineSeparatorSelected guibg=NONE
  --     augroup END
  --   ]])
  -- end,
}

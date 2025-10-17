return {
  "akinsho/bufferline.nvim",
  dependencies = { "sainnhe/sonokai" },
  event = "VeryLazy",
  opts = {

    options = {
      mode = "buffers",
      -- style_preset = bufferline.style_preset.minimal,
      show_buffer_close_icons = false,
      show_close_icon = false,
      always_show_bufferline = false,
    },
  },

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

return {
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    opts = {
      contrast = "hard",
      transparent_mode = false,
      italic = {
        strings = true,
        comments = true,
        operators = false,
        folds = true,
      },
      overrides = {
        SignColumn = { bg = "#1d2021" },
        -- hard contrast bg, matches your Kitty background exactly
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "gruvbox" },
  },
}

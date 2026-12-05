return {
  "lervag/vimtex",
  lazy = false, -- VimTeX should not be lazy loaded
  -- tag = "v2.15", -- uncomment to pin to a specific release
  init = function()
    vim.g.vimtex_view_method = "zathura"
    -- Compiler defaults to latexmk; uncomment to use latexrun instead:
    -- vim.g.vimtex_compiler_method = "latexrun"
  end,
}

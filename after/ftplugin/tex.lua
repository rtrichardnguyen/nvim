-- Buffer-local settings for TeX files (loaded after vimtex's ftplugin).

-- <localleader>ln: insert a blank LaTeX document stub at the cursor.
-- Uses Neovim's built-in vim.snippet, so <Tab>/<S-Tab> jump between
-- title -> author -> body.
-- (\ls is taken by vimtex's toggle-main, so "n" for "new".)
local stub = table.concat({
  [[\\documentclass{article}]],
  [[]],
  [[\\usepackage[utf8]{inputenc}]],
  [[\\usepackage[T1]{fontenc}]],
  [[\\usepackage{amsmath}]],
  [[\\usepackage{amssymb}]],
  [[\\usepackage{graphicx}]],
  [[\\usepackage{hyperref}]],
  [[]],
  [[\\title{${1:Title}}]],
  [[\\author{${2:Author}}]],
  [[\\date{\\today}]],
  [[]],
  [[\\begin{document}]],
  [[]],
  [[\\maketitle]],
  [[]],
  [[$0]],
  [[]],
  [[\\end{document}]],
}, "\n")

vim.keymap.set("n", "<localleader>ln", function()
  -- In an empty buffer, replace the blank line instead of leaving it above.
  if vim.api.nvim_buf_line_count(0) == 1 and vim.api.nvim_get_current_line() == "" then
    vim.api.nvim_win_set_cursor(0, { 1, 0 })
  else
    vim.cmd("normal! o")
    vim.cmd("normal! 0d$")
  end
  vim.snippet.expand(stub)
end, { buffer = true, desc = "Insert LaTeX document stub" })

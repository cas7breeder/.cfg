vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_hl(0, "Whitespace", { fg = "#00ff00", bold = true })
vim.api.nvim_set_hl(0, "SpecialKey", { fg = "#ff5555", bold = true })

-- Window splits: each window keeps its own statusline, drawn as a thin line
-- with the file name in its bottom-right corner. The line also serves as the
-- divider between horizontal splits; vertical splits use WinSeparator.
vim.opt.laststatus = 2
vim.opt.fillchars:append({ stl = "─", stlnc = "─", vert = "│" })

function _G.split_statusline()
  local active = vim.g.statusline_winid == vim.api.nvim_get_current_win()
  local name_hl = active and "%#StatusLineFile#" or "%#StatusLineFileNC#"
  return "%=" .. name_hl .. " %f %m" .. "%*"
end
vim.opt.statusline = "%!v:lua.split_statusline()"

vim.api.nvim_set_hl(0, "StatusLine", { fg = "#4c566a", bg = "none" })
vim.api.nvim_set_hl(0, "StatusLineNC", { fg = "#4c566a", bg = "none" })
vim.api.nvim_set_hl(0, "StatusLineFile", { fg = "#6cb6eb", bg = "none", bold = true })
vim.api.nvim_set_hl(0, "StatusLineFileNC", { fg = "#7e8294", bg = "none" })
vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#4c566a", bg = "none" })

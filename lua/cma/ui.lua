-- SPDX-FileCopyrightText: 2026 Carlos Madrid
--
-- SPDX-License-Identifier: MIT

vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.list = true
vim.o.listchars = 'space:·,tab:→ ,trail:•,nbsp:␣,extends:>,precedes:<'
vim.o.winborder = 'rounded'
vim.o.scrolloff = 10
vim.o.sidescrolloff = 10

-- Ruler right after the line limit: textwidth (a repo's max_line_length),
-- else 80.
vim.o.colorcolumn = '81'
vim.api.nvim_create_autocmd('BufWinEnter', {
        callback = function()
                vim.wo.colorcolumn = vim.bo.textwidth > 0 and '+1' or '81'
        end,
})

vim.api.nvim_create_autocmd('TextYankPost', {
        callback = function() vim.hl.on_yank() end,
})

require 'cma.colors'
require 'cma.plugins.mini-statusline'
require 'cma.plugins.mini-hipatterns'

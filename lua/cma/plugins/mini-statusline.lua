-- SPDX-FileCopyrightText: 2026 Carlos Madrid
--
-- SPDX-License-Identifier: MIT

vim.pack.add {
        'https://github.com/nvim-mini/mini.icons',
        'https://github.com/nvim-mini/mini.statusline',
}

require('mini.icons').setup()
require('mini.statusline').setup()

-- The status line shows the mode.
vim.o.showmode = false

-- SPDX-FileCopyrightText: 2026 Carlos Madrid
--
-- SPDX-License-Identifier: MIT

vim.pack.add { 'https://github.com/nvim-mini/mini.hipatterns' }

-- todo-comments.nvim's default words, grouped by its colours.
local groups = {
        MiniHipatternsFixme = { 'FIX', 'FIXME', 'BUG', 'FIXIT', 'ISSUE' },
        MiniHipatternsHack = { 'HACK', 'WARN', 'WARNING', 'XXX' },
        MiniHipatternsTodo = { 'TODO' },
        MiniHipatternsNote = {
                'NOTE',
                'INFO',
                'PERF',
                'OPTIM',
                'PERFORMANCE',
                'OPTIMIZE',
                'TEST',
                'TESTING',
                'PASSED',
                'FAILED',
        },
}

local highlighters = {}
for group, words in pairs(groups) do
        for _, word in ipairs(words) do
                -- Whole words only; _ counts as a letter, so TEST_FOO is skipped.
                local pattern = '%f[%w_]()' .. word .. '()%f[^%w_]'
                highlighters[word] = { pattern = pattern, group = group }
        end
end

require('mini.hipatterns').setup { highlighters = highlighters }

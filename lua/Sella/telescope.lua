local telescope = require('telescope')
local builtin = require('telescope.builtin')

telescope.setup({
    defaults = {
        file_ignore_patterns = {
            -- VCS / IDE / cache directories
            "^%.git[/\\]", "[/\\]%.git[/\\]",
            "^%.vs[/\\]", "[/\\]%.vs[/\\]",
            "^%.cache[/\\]", "[/\\]%.cache[/\\]",

            -- Build & dependency directories (CMake, C++, C#, Zig, JS)
            "^build[/\\]", "[/\\]build[/\\]",
            "^out[/\\]", "[/\\]out[/\\]",
            "^CMakeFiles[/\\]", "[/\\]CMakeFiles[/\\]",
            "^vcpkg_installed[/\\]", "[/\\]vcpkg_installed[/\\]",
            "^bin[/\\]", "^obj[/\\]",
            "^zig%-out[/\\]", "^%.zig%-cache[/\\]",
            "^node_modules[/\\]", "[/\\]node_modules[/\\]",

            -- Common compiled / binary build artifacts
            "%.exe$", "%.dll$", "%.lib$", "%.a$",
            "%.obj$", "%.o$", "%.pdb$", "%.ilk$",
            "%.exp$", "%.idb$", "%.pch$", "%.spv$",
        },
    },
})

vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
vim.keymap.set('n', '<C-p>', builtin.git_files, {})
vim.keymap.set('n', '<leader>ps', function()
    builtin.grep_string({ search = vim.fn.input("Grep > ") })
end)
vim.keymap.set('n', '<leader>pd', builtin.diagnostics, { desc = "All diagnostics (Telescope)" })
vim.keymap.set('n', '<leader>pe', function()
    builtin.diagnostics({ severity = vim.diagnostic.severity.ERROR })
end, { desc = "All errors (Telescope)" })

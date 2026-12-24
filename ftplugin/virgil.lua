-- ~/.config/nvim/ftplugin/virgil.lua

-- Use `opt_local` so these settings only affect the current Virgil buffer
vim.opt_local.expandtab = false -- Indent with tabs, as upstream Virgil and Wizard do
vim.opt_local.shiftwidth = 8 -- Number of spaces for each indentation level
vim.opt_local.tabstop = 8 -- Number of spaces a <Tab> character represents
vim.opt_local.softtabstop = 8 -- Number of spaces inserted when you hit the Tab key

local undo = "setlocal expandtab< shiftwidth< tabstop< softtabstop<"
vim.b.undo_ftplugin = vim.b.undo_ftplugin and (vim.b.undo_ftplugin .. " | " .. undo) or undo

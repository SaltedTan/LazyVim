-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Compiler Project Shortcuts (uppercase so <leader>cl stays LazyVim's Lsp Info)
local function run_local_script(path)
  if vim.fn.filereadable(path) ~= 1 then
    vim.notify("Script not found in cwd: " .. path, vim.log.levels.WARN)
    return
  end
  vim.cmd("!" .. vim.fn.shellescape(path))
end

vim.keymap.set("n", "<leader>cB", function()
  run_local_script("./build.sh")
end, { desc = "Run compiler build script" })
vim.keymap.set("n", "<leader>cU", function()
  run_local_script("./update_lsp.sh")
end, { desc = "Update LSP compile_commands.json" })

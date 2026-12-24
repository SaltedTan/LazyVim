vim.filetype.add({
  extension = {
    v3 = "virgil",
  },
})

-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

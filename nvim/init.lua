require("config.lazy")
require("cinnamon")
require("plugins.catppuccin")
require("plugins.mason")

-- Disables progress messages for LSPs, they are annoying.
vim.lsp.handlers["$/progress"] = function() end

vim.wo.wrap = true
vim.o.swapfile = false

vim.o.tabstop = 4
vim.o.softtabstop = 4

vim.diagnostic.config({
   float = {
      wrap = true,
      border = "rounded", -- looks nice
   },
})

vim.cmd("colorscheme catppuccin-mocha")

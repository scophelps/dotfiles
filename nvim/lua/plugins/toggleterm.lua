-- ~/.config/nvim/lua/plugins/toggleterm.lua
return {
   "akinsho/toggleterm.nvim",
   version = "*",
   config = function()
      local toggleterm = require("toggleterm")

      -- Setup toggleterm default behavior
      toggleterm.setup({
         size = 20, -- default height for horizontal terminals
         open_mapping = [[<c-\>]], -- Ctrl-\ to toggle
         direction = "horizontal", -- default terminal direction
         shade_terminals = true,
         shading_factor = 2,
         start_in_insert = true,
         persist_size = true,
         close_on_exit = false,
         float_opts = {
            border = "curved",
            winblend = 0,
         },
      })

      -- Lazygit terminal with wider size
      local Terminal = require("toggleterm.terminal").Terminal
      local lazygit = Terminal:new({
         cmd = "lazygit",
         hidden = true,
         direction = "float", -- floating window
         float_opts = {
            border = "curved",
            width = 140, -- wider than default
            height = 40,
            winblend = 20, -- slight transparency
         },
         close_on_exit = true,
      })

      -- Keymap to toggle Lazygit
      vim.keymap.set("n", "<leader>gg", function()
         lazygit:toggle()
      end, { noremap = true, silent = true })
   end,
}

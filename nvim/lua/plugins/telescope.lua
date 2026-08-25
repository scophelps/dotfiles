return {
   {
      "nvim-telescope/telescope.nvim",
      dependencies = {
         "nvim-lua/plenary.nvim",
         "nvim-telescope/telescope-fzf-native.nvim", -- optional, for faster fuzzy search
      },
      lazy = false, -- load immediately
      priority = 900, -- load before other plugins that depend on it
      config = function()
         local telescope = require("telescope")
         local actions = require("telescope.actions")

         telescope.setup({
            defaults = {
               prompt_prefix = " ",
               selection_caret = " ",
               path_display = { "smart" },
               mappings = {
                  i = {
                     ["<C-n>"] = actions.cycle_history_next,
                     ["<C-p>"] = actions.cycle_history_prev,
                     ["<C-j>"] = actions.move_selection_next,
                     ["<C-k>"] = actions.move_selection_previous,
                     ["<C-c>"] = actions.close,
                  },
                  n = {
                     ["q"] = actions.close,
                     ["j"] = actions.move_selection_next,
                     ["k"] = actions.move_selection_previous,
                  },
               },
            },
            pickers = {
               find_files = {
                  theme = "dropdown",
                  previewer = true,
               },
               buffers = {
                  theme = "dropdown",
                  previewer = false,
               },
            },
            extensions = {
               fzf = {
                  fuzzy = true,
                  override_generic_sorter = true,
                  override_file_sorter = true,
                  case_mode = "smart_case",
               },
            },
         })

         -- Load fzf extension if installed
         pcall(telescope.load_extension, "fzf")

         -- Keybindings
         local map = vim.api.nvim_set_keymap
         local opts = { noremap = true, silent = true }

         map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", opts)
         map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", opts)
         map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", opts)
         map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", opts)
         map("n", "<leader>fc", "<cmd>Telescope commands<CR>", opts)
         map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>", opts)
      end,
   },
   {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
      cond = vim.fn.executable("make") == 1,
   },
}

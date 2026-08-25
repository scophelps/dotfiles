return {
   {
      "catppuccin/nvim",
      name = "catppuccin",
      priority = 1000, -- make sure it's loaded first
      lazy = false,
      config = function()
         -- setup Catppuccin
         require("catppuccin").setup({
            flavour = "mocha", -- latte, frappe, macchiato, mocha
            float = {
               transparent = false,
               solid = false,
            },
            transparent_background = false,
            dim_inactive = {
               enabled = true,
               shade = "dark",
               percentage = 0.15,
            },
            term_colors = true,
            integrations = {
               cmp = true,
               gitsigns = true,
               nvimtree = true,
               telescope = true,
               -- add more integrations as needed
            },
         })
      end,
   },
}

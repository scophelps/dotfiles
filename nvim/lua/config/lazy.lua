local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
   local lazyrepo = "https://github.com/folke/lazy.nvim.git"
   local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
   if vim.v.shell_error ~= 0 then
      vim.api.nvim_echo({
         { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
         { out, "WarningMsg" },
         { "\nPress any key to exit..." },
      }, true, {})
      vim.fn.getchar()
      os.exit(1)
   end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
   spec = {
      -- add LazyVim and import its plugins
      { "LazyVim/LazyVim", import = "lazyvim.plugins" },
      -- import/override with your plugins
      { "mason-org/mason-lspconfig.nvim", config = function() end },
      {
         "folke/todo-comments.nvim",
         dependencies = { "nvim-lua/plenary.nvim" },
         opts = {},
      },
      {
         "neovim/nvim-lspconfig",
         keys = {
            -- disable default K hover
            { "K", false },

            -- add your own mappings
            { "H", "<cmd>echo 'hello'<cr>", desc = "Say hello" },
         },
      },
      {
         "nvim-treesitter/nvim-treesitter",
         opts = { ensure_installed = { "cpp" } },
         dependencies = { "OXY2DEV/markview.nvim" },
      },
      {
         "p00f/clangd_extensions.nvim",
         lazy = true,
         config = function() end,
         opts = {
            inlay_hints = {
               inline = false,
            },
            ast = {
               --These require codicons (https://github.com/microsoft/vscode-codicons)
               role_icons = {
                  type = "",
                  declaration = "",
                  expression = "",
                  specifier = "",
                  statement = "",
                  ["template argument"] = "",
               },
               kind_icons = {
                  Compound = "",
                  Recovery = "",
                  TranslationUnit = "",
                  PackExpansion = "",
                  TemplateTypeParm = "",
                  TemplateTemplateParm = "",
                  TemplateParamObject = "",
               },
            },
         },
      },
      { import = "plugins" },
   },
   defaults = {
      -- By default, only LazyVim plugins will be lazy-loaded. Your custom plugins will load during startup.
      -- If you know what you're doing, you can set this to `true` to have all your custom plugins lazy-loaded by default.
      lazy = false,
      -- It's recommended to leave version=false for now, since a lot the plugin that support versioning,
      -- have outdated releases, which may break your Neovim install.
      version = false, -- always use the latest git commit
      -- version = "*", -- try installing the latest stable version for plugins that support semver
   },
   install = { colorscheme = { "tokyonight", "habamax", "catppuccin" } },
   checker = {
      enabled = true, -- check for plugin updates periodically
      notify = false, -- notify on update
   }, -- automatically check for plugin updates
   performance = {
      rtp = {
         -- disable some rtp plugins
         disabled_plugins = {
            "gzip",
            -- "matchit",
            -- "matchparen",
            -- "netrwPlugin",
            "tarPlugin",
            "tohtml",
            "tutor",
            "zipPlugin",
         },
      },
   },
})

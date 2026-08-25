return {
   {
      "neovim/nvim-lspconfig",
      opts = {
         servers = {
            clangd = {
               cmd = {
                  "clangd",
                  "--background-index",
                  "--clang-tidy",
                  "--header-insertion=never",
                  -- 👇 Add custom include directories here
                  "--compile-commands-dir=/Users/scotty/Development/flipperzero-firmware/build/f7-firmware-D/furi/",
                  "--query-driver=**",
               },
            },
         },
      },
   },
}

# Scotty's Lazy Vim configuration

## Mods:
* [blink](https://github.com/saghen/blink.cmp)
* [catppuccin](https://github.com/catppuccin/nvim)
* [cinnamon](https://github.com/declancm/cinnamon.nvim)
* [cyberdream](https://github.com/scottmckendry/cyberdream.nvim)
* [markview](https://github.com/OXY2DEV/markview.nvim)
* [mason](https://github.com/mason-org/mason.nvim)
* [telescope](https://github.com/nvim-telescope/telescope.nvim)
* [toggleterm](https://github.com/akinsho/toggleterm.nvim)

## Keymaps:

* Swap j and k: it feels closer to wasd to me
* Mappings with \<leader\>m:
  - **m**: runs **make** on the root directory
  - **c**: runs **make clean** on the root directory
  - **r**: runs **make run** on the root directory
* **\<leader\>qw**: Shorthand for **\:wqa**
* Slight changes to gg and G:
  - **gg → gg0**: Now jumps to the first character of the first line
  - **G  → G$**: Now jumps to the last character of the last line
* O: Now inserts a new-line after the cursor
* J: Still joins lines, the cursor just stays at its current position instead of moving forward

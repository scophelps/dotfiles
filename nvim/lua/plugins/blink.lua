-- lua/plugins/blink.lua
return {
   "saghen/blink.cmp",
   opts = {
      completion = {
         list = {
            selection = {
               preselect = false, -- disable auto-select of first item
               auto_insert = false, -- disable inserting automatically when selecting
            },
         },
      },
   },
}

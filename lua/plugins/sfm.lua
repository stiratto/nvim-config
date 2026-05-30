return {
  'dinhhuy258/sfm.nvim',
  config = function()
    require("sfm").setup({
      view = {
        -- side = "right",
        float = {
          enable = true,
          config = {
            relative = "editor",
            border = "none",
            width = 100, -- int or function
            height = 100, -- int or function
            row = 1, -- int or function
            col = 130 -- int or function
          }
        },
        selection_render_method = "highlight" -- render method of selected entries, can be `icon`, `sign`, `highlight`.
      },
      renderer = {
        icons = {
          file = {
            default = "",
            symlink = " ",
          },
          folder = {
            default = "",
            open = "",
            symlink = "",
            symlink_open = "",
          },
          indicator = {
            folder_closed = "",
            folder_open = "",
            file = "",
          },
          selection = "",
        }
      },
    })
  end
}

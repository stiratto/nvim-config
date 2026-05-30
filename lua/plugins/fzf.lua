return {
  'ibhagwan/fzf-lua',
  config = function()
    local fzf = require("fzf-lua")
    fzf.setup({
      files = {
        file_icons = false
      },
      oldfiles = {
        file_icons = false
      },
      grep = {
        file_icons = false
      },
    })
  end
}

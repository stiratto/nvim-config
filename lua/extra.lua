vim.cmd 'syntax on'
-- loads the colorscheme b4 everything
-- vim.cmd("colorscheme tokyonight-moon")
-- vim.cmd("colorscheme tokyonight-night")
vim.cmd("colorscheme koda")
-- vim.cmd("colorscheme lackluster-hack")
-- vim.cmd("colorscheme ash")
-- vim.cmd("colorscheme molokai")
-- vim.cmd("colorscheme elflord")
-- vim.cmd("highlight Normal guibg=#0000aa guifg=#ffffff")
-- vim.cmd("highlight Comment guifg=#55ffff")
-- vim.cmd("highlight String guifg=#55ff55")
-- vim.cmd("highlight Keyword guifg=#ff55ff")
-- vim.cmd("highlight Function guifg=#ffff55")
-- vim.cmd("highlight Identifier guifg=#ffffff")
-- vim.cmd("highlight Type guifg=#55ffff")
-- vim.cmd("highlight Error guifg=#ff5555")
vim.treesitter.language.register("html", "marko")
vim.api.nvim_set_hl(0, "NormalFloat", { bg = NONE })
vim.api.nvim_set_hl(0, 'FloatBorder', { link = NONE }) 
vim.api.nvim_set_hl(0, "TabLineFill", { bg = "NONE", fg = "NONE" })
-- vim.api.nvim_set_hl(0, "Normal", {bg = "#050523"})

vim.api.nvim_set_hl(0, "Folded", { bg = "NONE" })
vim.api.nvim_set_hl(0, "StatusLineNC", {bg = "NONE"})
vim.api.nvim_set_hl(0, "SFMSelection", {bg="#303030"})

-- our current colors w all white
-- vim.api.nvim_set_hl(0, "Keyword", {fg="#C8BA9F"}) 
-- vim.api.nvim_set_hl(0, "Conditional", {fg="#C8BA9F"})

vim.o.laststatus = 0


vim.api.nvim_create_augroup('transparent_signs', { clear = true })
vim.api.nvim_create_autocmd('ColorScheme', {
   group = 'transparent_signs',
   callback = function()
      vim.cmd('highlight SignColumn guibg=NONE')
   end,
})
-- vim.opt.signcolumn = "no"

-- vim.cmd("set foldmethod=indent")
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.wo.foldmethod = "expr"
vim.opt.linespace = 2
vim.wo.foldexpr = "nvim_treesitter#foldexpr()"
vim.opt.fillchars = { eob = " ", fold = "-", stl = "-" }
vim.wo.foldnestmax = 3
vim.wo.foldminlines = 1
vim.wo.foldlevel = 1
vim.opt.mouse = ""
vim.wo.foldtext =
[[substitute(getline(v:foldstart),'\\t',repeat('\ ',&tabstop),'g').'...'.trim(getline(v:foldend)) . ' (' . (v:foldend - v:foldstart + 1) . ' lines)']]
vim.g.loaded_perl_provider = 0
vim.opt.compatible = false
vim.opt.showmatch = true
vim.opt.ignorecase = true
vim.opt.mouse = "a"
vim.opt.wrap = false 
-- vim.opt.linebreak = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.swapfile = false
vim.opt.tabstop = 2
vim.opt.softtabstop = 3
vim.opt.expandtab = true
vim.opt.modeline = true
vim.opt.breakindent = true
vim.opt.numberwidth = 3
vim.opt.showbreak = "↳ "
-- vim.opt.textwidth = 70
vim.opt.shiftwidth = 2
vim.opt.autoindent = true
vim.opt.number = true
vim.opt.wildmode = { "longest", "list" }
vim.cmd("filetype plugin indent on")
vim.opt.clipboard = "unnamedplus"
vim.opt.cursorline = true
vim.opt.showtabline = 0
vim.opt.ttyfast = true
vim.opt.mouse = ""
vim.opt.timeoutlen = 300
vim.opt.inccommand = "split"
vim.opt.updatetime = 200
vim.opt.virtualedit = "block"
vim.opt.showmode = false
vim.opt.cmdheight = 0
vim.opt.pumheight = 8
vim.opt.pumwidth = 20
vim.opt.pumblend = 15
vim.opt.smartcase = true
vim.opt.backup = false
vim.opt.swapfile = false
vim.opt.undofile = false
vim.opt.smartindent = true
vim.opt.scrolloff=99
vim.opt.sidescrolloff = 6
vim.opt.guicursor = {
  "n-v-c:block",     
  "i-ci:ver25",     
  "r-cr:ver25",    
}

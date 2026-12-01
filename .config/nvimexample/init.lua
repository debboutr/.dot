require("config.lazy")
require("config.keymaps")

vim.opt.shiftwidth = 2
vim.opt.clipboard = "unnamedplus"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.formatoptions = 'jcroqlnt' -- 't' enables auto-wrap, 'a' can be added for auto-reflow
vim.o.textwidth = 80
vim.o.ignorecase = true
vim.opt.spelllang = "en_us"
vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"
vim.opt.undofile = true

 -- make the background transparent
vim.cmd [[
  highlight Normal guibg=none
  highlight NonText guibg=none
  highlight Normal ctermbg=none
  highlight NonText ctermbg=none
]]


vim.api.nvim_create_autocmd('TextYankPost', {
  desc = "Highlight when yanking text",
  group = vim.api.nvim_create_augroup('tutuorial-highlight-yank', { clear = true}),
  callback = function ()
    vim.highlight.on_yank()
  end,
})

vim.api.nvim_create_autocmd('TermOpen', {
  group = vim.api.nvim_create_augroup('custom-term-open', { clear = true}),
  callback = function ()
    vim.opt.number = false
    vim.opt.relativenumber = false
  end,
})


P = function(v)
  -- GTK! this can only print a single table!
  -- you can also use it w/o the call solely on a line, IT RETURNS!!
  print(vim.inspect(v))
  return v
end

-- P(vim.opt.hlsearch:get())
-- this is fucked when using in `init` because it is returning something?
-- I think it's because it returns a table, the call above ↑ doesn't throw the
-- same error if I hit <esc> when the printed table occupies the screen
--P(vim.opt.hlsearch)

-- for lua filetypes!! THIS IS A WAY TO CONFIG KEYWORDS!!
-- vim.cmd [[ hi @function.builtin.lua guifg=yellow ]]
-- for all filetypes!!
-- vim.cmd [[ hi @function.builtin guifg=yellow ]]
vim.api.nvim_create_autocmd("FileType", {
    pattern = "vimwiki",
    callback = function()
        vim.opt.textwidth = 72
        vim.opt.formatoptions = vim.opt.formatoptions + "t"
    end,
})   

vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = "*.py",
  callback = function()
    vim.cmd("silent !~/.venv/bin/ruff format %")
    -- vim.notify("ruffed!", vim.log.levels.INFO)
    local cur_pos = vim.fn.winsaveview()
    vim.cmd("edit")
    vim.fn.winrestview(cur_pos)
  end,
})   

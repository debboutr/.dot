-- these are useful after populating the quickfixlist!!key
vim.keymap.set("n", "<M-j>", "<cmd>cnext<CR>", {desc = "Go to the next item in quickfixlist!!"})
vim.keymap.set("n", "<M-k>", "<cmd>cprev<CR>", {desc = "Go to the previous item in quickfixlist!!"})
-- source the whole file!!!
vim.keymap.set("n", "<space><space>x", "<cmd>source %<CR>", {desc = "Source the whole file!!"})
-- source the current line in lua!!
vim.keymap.set("n", "<space>x", ":.lua<CR>", {desc = "Source the whole file!!"})
-- source the visual selection!!
vim.keymap.set("v", "<space>x", ":lua<CR>", {desc = "Source the whole file!!"})
-- vim.keymap.set("n", "}", "}zz", {desc = "center the highlighted selection"})
-- vim.keymap.set("n", "{", "{zz", {desc = "center the highlighted selection"})
vim.keymap.set("n", "n", "nzz", {desc = "center the highlighted selection"})
vim.keymap.set("n", "N", "Nzz", {desc = "center the highlighted selection"})

vim.keymap.set("n", "<space>cd", function ()
  local dir = vim.fn.expand('%:p:h')
  vim.cmd( "cd " .. dir)
end, {desc="cd into this files directory"})

-- clear highlighting
vim.keymap.set("n", "<Esc>", "<Esc>:nohl<CR>", { desc = "remove highlights when exiting insert mode" })

vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Escape insert mode in terminal!!" })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move visual selection down!!" })

vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move visual selection up!!" })

vim.keymap.set("n", "<space>fd", vim.cmd.Ex, {desc="Netrw Files!!"})

vim.keymap.set("n", "<space>fk", require('telescope.builtin').keymaps, {desc="Find Keymappings!!"})

vim.keymap.set("n", "<space>fo", require('telescope.builtin').oldfiles, {desc="Find old files"})

vim.keymap.set("n", "<space>ff", require('telescope.builtin').find_files, {desc="Find Files in this director!"})

vim.keymap.set("n", "<space>fh", require('telescope.builtin').help_tags, {desc="Find Help tags!!"})

vim.keymap.set("n", "<space>fc", function ()
  require('telescope.builtin').find_files {
    cwd = vim.fn.stdpath("config") 
  }
end, {desc="Find Files in your config!!"})

vim.keymap.set("n", "<space>fp", function ()
  require('telescope.builtin').live_grep {
    cwd = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy"),
    prompt_title = "Search word/s in lazy plugins",
  }
end, {desc="Find Files in your plugin repos!!"})

vim.keymap.set('n', '<leader><leader>b', buffer_searcher, {desc="search the buffers"})


vim.keymap.set("n", "<space>fw", function ()
  live_multigrep {
    theme="ivy",
  }
end, {desc="Find Words w/ ripgrep!! doublespace for glob syntax!!"})

vim.keymap.set("n", "<space>st", function ()
  vim.cmd.vnew()
  vim.cmd.term()
  vim.cmd.wincmd("L")
  -- vim.api.nvim_win_set_width(0, 47)
  _G.job_id = vim.bo.channel
  vim.fn.feedkeys("L", "n")
  vim.fn.chansend(job_id, { "/home/rick/.venv/bin/python\r\n"})
  -- not working in ipython because of the newlines?
  -- vim.fn.chansend(job_id, { "%clear\r\n"})
  vim.fn.feedkeys(":wincmd h\r\n", "n") -- like Ctrl - W - h
end, {desc="ipython terminal window"})

vim.keymap.set("n", "<space>rr", function ()
  local line = vim.api.nvim_get_current_line()
  vim.fn.chansend(job_id, { line.."\r\n"})
end, { desc = "execute lines in buffer over in terminal"})

vim.keymap.set("v", "<leader>rr", function ()
  start = vim.fn.getpos("v")
  stop = vim.fn.getpos(".")
  -- P(start)
  if stop[2] < start[2] then
    start, stop = stop, start
  end
  -- apply the length of the last line for the
  -- column value to the end of the line
  if not (#vim.fn.getline(stop[2]) == 0) then
    stop[3] = #vim.fn.getline(stop[2])
  end
  lines = vim.fn.getregion(start, stop, {type = "V"})
  bufnr = vim.api.nvim_get_current_buf()
  start_space = vim.fn.match(lines[0], '\\S')
  stop_space = vim.fn.match(lines[#lines], '\\S')
  -- _G.job_id = vim.bo.channel
  -- P(_G.job_id)
  for _, line in pairs(lines) do
    -- P(line)
    code = vim.fn.trim(line, "\r\n", 2)
    vim.fn.chansend(_G.job_id, { code .. "\r" })
  end
  if not (start_space == stop_space) then
    vim.fn.chansend(job_id, { "\r\n" })
  end
end, { desc = "run python from visual mode!"})

vim.keymap.set("n", "<space>dock", function ()
  -- vim.fn.chansend(job_id, { "docker ps\r\n" })
  vim.fn.chansend(job_id, { "docker ps --format '{{.Names}}'\r\n"})
end, { desc = "call docker ps in the terminal that was brought up by the command above!!"})


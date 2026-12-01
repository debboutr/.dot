local pickers = require('telescope.pickers')
local finders = require('telescope.finders')
local make_entry = require('telescope.make_entry')
local conf = require('telescope.config').values

local themes = require("telescope.themes")


-- P(require('telescope.config').values)

-- ctrl + q will move all of the files in the picker into the quickfixlist


live_multigrep = function (opts)
  opts = opts or {}
  opts.cwd = opts.cwd or vim.uv.cwd()
  local finder = finders.new_async_job {
    command_generator = function (prompt)
      if not prompt or prompt == "" then
	return nil
      end
      -- this is a double space, the second arg if there is one will glob search
      pieces = vim.split(prompt, "  ")
      local args = { "rg" }
      if pieces[1] then
	table.insert(args, "-e")
	table.insert(args, pieces[1])
      end
      
      if pieces[2] then
	table.insert(args, "-g")
	table.insert(args, pieces[2])
      end
      
      return vim.tbl_flatten {
	args,
	{ "--color=never", "--no-heading", "--with-filename", "--line-number", "--column", "--smart-case" },
      }
    end,
    entry_maker = make_entry.gen_from_vimgrep(opts),
    cwd = opts.cwd,
  }

  -- print("herre is am")
  -- P(themes.get_ivy())
  pickers.new(
    themes.get_ivy(), -- Applies all default ivy theme settings
    {
    debounce = 100,
    prompt_title = opts.cwd,
    prompt_prefix = "🔎 ",
    finder = finder,
    previewer = conf.grep_previewer(opts),
    sorter = require('telescope.sorters').empty()
  }):find()
end

-- require("telescope.pickers").new(
--     themes.get_ivy(), -- Applies all default ivy theme settings
--     {
--         finder = require("telescope.finders").new_table({
--             results = { "item1", "item2" },
--         }),
--         previewer = conf.file_previewer(conf.pickers.my_picker), -- Use default previewer
--         sorter = conf.generic_sorter(conf.pickers.my_picker), -- Use default sorter
--     }
-- ):find()   

	  -- pickers = {
	  --   find_files = {
	  --     theme = "ivy",
	  --     sorting_strategy = "ascending",
	  --     prompt_title = "",
	  --     prompt_prefix = "🔎 ",
	  --     results_title = "",
	  --     preview_title = "",
	  --   },

-- vim.keymap.set("n", "<space>fw", live_multigrep, {desc="Find Words w/ ripgrep!! doublespace for glob syntax!!"})


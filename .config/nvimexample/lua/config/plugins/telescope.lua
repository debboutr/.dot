  return {
    {
      'nvim-telescope/telescope.nvim',
      tag = '0.1.8',
      -- branch = '0.1.x',
      dependencies = { 
	'nvim-lua/plenary.nvim',
	{ 'nvim-telescope/telescope-fzf-native.nvim', build='make' },
      },
      config = function ()
	require("telescope").setup {
	  pickers = {
	    find_files = {
	      theme = "ivy",
	      sorting_strategy = "ascending",
	      prompt_title = "",
	      prompt_prefix = "🔎 ",
	      results_title = "",
	      preview_title = "",
	    },
	    oldfiles = {
	      theme = "ivy",
	      sorting_strategy = "ascending",
	      prompt_title = "",
	      prompt_prefix = "🔎 ",
	      results_title = "",
	      preview_title = "",
	    },
	    keymaps = {
	      theme = "ivy",
	      sorting_strategy = "ascending",
	      prompt_title = "",
	      prompt_prefix = "🔎 ",
	    },
	    help_tags = {
	      theme = "ivy",
	      sorting_strategy = "ascending",
	      prompt_title = "",
	      prompt_prefix = " ",
	      results_title = "",
	      preview_title = "",
	      prompt_prefix = "🔎 ",
	    },
	    buffers = {
	      theme = "ivy",
	      prompt_prefix = "🔎 ",
	    },
	    live_grep = {
	      theme = "ivy",
	      sorting_strategy = "ascending",
	      prompt_title = "",
	      prompt_prefix = "🔎 ",
	      results_title = "",
	      preview_title = "",
	    }
	  },
	  extensions = {
	    fzf = {}
	  }
	}
	require('telescope').load_extension('fzf')
	-- search for words and file regex's
	require("config.telescope.multigrep")
	-- buffer navigation w/ delete
	require("config.telescope.buffers")
      end
      }
    }

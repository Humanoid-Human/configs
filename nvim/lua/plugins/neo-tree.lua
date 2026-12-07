local w = 24
pcall(function () w = require('local').ntree_width end)

return {
	"nvim-neo-tree/neo-tree.nvim",
	name = "neotree",
  	dependencies = {
    	"nvim-lua/plenary.nvim",
    	"MunifTanjim/nui.nvim",
    	"nvim-tree/nvim-web-devicons"
  	},
  	lazy = false,
  	---@module 'neo-tree'
  	---@type neotree.Config
  	opts = {
		close_if_last_window = true,
		
		window = {
			width = w,
			mappings = {
				["<tab>"] = function(state)
					state.commands["open"](state)
					vim.cmd("Neotree reveal")
				end,
			}
		},

		event_handlers = {
			{
				event = 'neo_tree_buffer_enter',
				handler = function() vim.cmd.stopinsert() end
			},
			{
				event = 'file_opened',
				handler = function() vim.cmd('Neotree show') end
			}
		},

		filesystem = {
			filtered_items = {
				visible = true,
				never_show = { '.git' },
			},
			hijack_netrw_behavior = 'open_current',
			-- probably not necessary due to autocmd, but w/e
			use_libuv_file_watcher = true,
		}
	}
}

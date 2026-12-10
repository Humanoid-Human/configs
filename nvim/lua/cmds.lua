-- custom cmds
vim.api.nvim_create_user_command(
	'Term',
	function ()
		vim.cmd.tabnew()
		vim.cmd.terminal()
		vim.cmd.startinsert()
	end,
	{}
)

-- autocommands

vim.api.nvim_create_autocmd(
	{ 'VimEnter' },
	{
		callback = function ()
			local noname = vim.api.nvim_buf_get_name(0) == ''
			if noname or vim.bo.filetype == 'netrw' then
				vim.cmd('Neotree current')
			else
				vim.cmd('Neotree reveal show')
			end
		end
	}
)

vim.api.nvim_create_autocmd(
	{ 'BufEnter' },
	{
		pattern = '*.md',
		callback = function () vim.opt_local.textwidth = 80 end
	}
)

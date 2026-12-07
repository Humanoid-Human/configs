-- autocommands

vim.api.nvim_create_autocmd(
	{ 'VimEnter' },
	{
		callback = function ()
			if vim.bo.filetype == 'netrw' then
				vim.cmd('Neotree current')
			else
				vim.cmd('Neotree show')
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

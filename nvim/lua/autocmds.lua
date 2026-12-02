-- autocommands

vim.api.nvim_create_autocmd(
	{ 'VimEnter' },
	{ command = 'Neotree show' }
)

vim.api.nvim_create_autocmd(
	{ 'BufEnter' },
	{
		pattern = '*.md',
		callback = function () vim.opt_local.textwidth = 80 end
	}
)

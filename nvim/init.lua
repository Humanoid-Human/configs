vim.keymap.set('n', '<SPACE>', '<Nop>')
vim.g.mapleader = ' '
vim.g.terminal_emulator = 'kitty'

require('config.lazy')

vim.cmd.colorscheme('catppuccin')

vim.opt.tabstop    = 4
vim.opt.shiftwidth = 4

vim.opt.number = true

vim.opt.clipboard = 'unnamedplus'

vim.opt.guicursor = { 't:blinkon0', 'i:ver25' }

local home_dir = os.getenv("HOME")
vim.opt.shell = 'env BASH_ENV="'..home_dir..'/.bashrc" bash'

vim.lsp.inlay_hint.enable()
vim.lsp.completion.enable()
vim.opt.completeopt = 'menu,popup'

-- maybe should move these to autocommands with patterns
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('gdscript')
vim.lsp.enable('clangd')
vim.lsp.enable('hls')
vim.lsp.enable('zls')
vim.lsp.enable('bash-language-server')

require('cmds')
require('keymaps')

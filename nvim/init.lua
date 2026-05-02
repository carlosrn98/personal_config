-- Set `\` as the leader key. MUST happen before plugins are loaded
-- (otherwise the wrong leader will be used). See `:help mapleader`
vim.g.mapleader = '\\'
vim.g.maplocalleader = '\\'

-- Ensure Go toolchain and gopls are on PATH inside nvim. Must be set before
-- LSP servers start.
vim.env.PATH = vim.env.PATH .. ':/usr/local/go/bin:' .. vim.env.HOME .. '/go/bin'

require('config.options')
require('config.keymaps')
require('config.autocmds')
require('config.lazy')

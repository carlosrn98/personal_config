-- [[ Setting options ]] See `:h vim.o`
-- For more options, you can see `:help option-list`

vim.o.number = true
vim.o.relativenumber = true

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.list = true
vim.o.confirm = true

-- Completion menu behavior (LSP autocomplete via vim.lsp.completion)
vim.o.completeopt = 'menuone,noselect,popup'

local opts = {
  spell = false,
  signcolumn = 'auto',
  wrap = false,
  shiftwidth = 4,
  tabstop = 4,
  softtabstop = 4,
  expandtab = true,
}

for k, v in pairs(opts) do
  vim.opt[k] = v
end

-- Sync clipboard between OS and Neovim. Schedule the setting after `UIEnter`
-- because it can increase startup-time. See `:help 'clipboard'`.
vim.api.nvim_create_autocmd('UIEnter', {
  callback = function()
    vim.o.clipboard = 'unnamedplus'
  end,
})

-- Bundled package: turn off search highlighting after 'updatetime' or insert mode
vim.cmd('packadd! nohlsearch')

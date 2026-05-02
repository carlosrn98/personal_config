return {
  {
    'nvim-telescope/telescope.nvim',
    cmd = 'Telescope',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope-file-browser.nvim',
    },
    keys = {
      {
        '<leader>ff',
        function() require('telescope.builtin').find_files() end,
        desc = 'Telescope: find files',
      },
      {
        '<leader>fg',
        function() require('telescope.builtin').live_grep() end,
        desc = 'Telescope: live grep',
      },
      {
        '<leader>fb',
        function() require('telescope').extensions.file_browser.file_browser() end,
        desc = 'Telescope: file browser',
      },
    },
    config = function()
      local telescope = require('telescope')
      telescope.setup({
        extensions = {
          file_browser = {
            hijack_netrw = false,
          },
        },
      })
      telescope.load_extension('file_browser')
    end,
  },
}

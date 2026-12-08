vim.pack.add({
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',
  {
    src = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
    version = vim.version.range('3'),
  },
})

require('neo-tree').setup({
  filesystem = {
    group_empty_dirs = true,
    scan_mode = 'deep',
    filtered_items = {
      visible = true,
    },
    window = {
      mappings = {
        ['ga'] = 'git_add_file',
        ['gu'] = 'git_unstage_file',
        ['gt'] = 'git_toggle_file_stage',
      },
    },
  },
})

vim.keymap.set('n', '<leader>ft', '<cmd>Neotree filesystem toggle<cr>', { desc = 'File tree' })
vim.keymap.set('n', '<leader>gS', '<cmd>Neotree git_status toggle<cr>', { desc = 'Git status tree' })

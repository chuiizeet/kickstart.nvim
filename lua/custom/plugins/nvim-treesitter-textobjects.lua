return {
  'nvim-treesitter/nvim-treesitter-textobjects',
  branch = 'main',
  dependencies = { 'nvim-treesitter/nvim-treesitter' },
  config = function()
    require('nvim-treesitter-textobjects').setup {
      select = { lookahead = true },
    }

    for lhs, capture in pairs { ac = '@call.outer', ic = '@call.inner' } do
      vim.keymap.set({ 'x', 'o' }, lhs, function()
        require('nvim-treesitter-textobjects.select').select_textobject(capture, 'textobjects')
      end, { desc = 'Treesitter ' .. capture })
    end
  end,
}

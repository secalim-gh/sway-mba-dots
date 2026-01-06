return {
  'mg979/vim-visual-multi',
  branch = 'master',
  init = function()
    -- Override default mappings to use Ctrl-d
    vim.g.VM_maps = {
      ['Find Under'] = '<C-d>',
      ['Find Subword Under'] = '<C-d>',
    }
  end,
}

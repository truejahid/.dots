return {
  {
    'nvim-mini/mini.pairs',
    version = '*',
    event = 'InsertEnter',
    opts = {},
  },
  {
    'nvim-mini/mini.surround',
    version = '*',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
      mappings = {
        add            = 'sa',
        delete         = 'sd',
        replace        = 'sr',
        find           = 'sf',
        find_left      = 'sF',
        highlight      = '',
        update_n_lines = '',
      },
    },
  },
}

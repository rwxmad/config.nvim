return {
  -- Autopairs
  {
    'echasnovski/mini.pairs',
    event = 'VeryLazy',
    opts = {
      modes = { insert = true, command = true, terminal = false },
      -- skip autopair when next character is one of these
      skip_next = [=[[%w%%%'%[%"%.%`%$]]=],
      -- skip autopair when the cursor is inside these treesitter nodes
      skip_ts = { 'string' },
      -- skip autopair when next character is closing pair
      -- and there are more closing pairs than opening pairs
      skip_unbalanced = true,
      -- better deal with markdown code blocks
      markdown = true,
    },
    config = function(_, opts)
      rwxmad.util.mini.pairs(opts)
    end,
  },
  -- Work with surrounding
  {
    'echasnovski/mini.surround',
    opts = {
      mappings = {
        add = 'gsa', -- Add surrounding in Normal and Visual modes
        delete = 'gsd', -- Delete surrounding
        find = 'gsf', -- Find surrounding (to the right)
        find_left = 'gsF', -- Find surrounding (to the left)
        highlight = 'gsh', -- Highlight surrounding
        replace = 'gsr', -- Replace surrounding
        update_n_lines = 'gsn', -- Update `n_lines`
      },
    },
    config = function(_, opts)
      require('mini.surround').setup(opts)
    end,
  },
  -- Go forward/backward with square brackets
  {
    'echasnovski/mini.bracketed',
    event = 'BufReadPost',
    config = function()
      local bracketed = require('mini.bracketed')
      bracketed.setup({
        -- builtin since 0.11: [b ]b, [q ]q, [l ]l, [d ]d
        buffer = { suffix = '' },
        quickfix = { suffix = '' },
        location = { suffix = '' },
        diagnostic = { suffix = '' },
        -- conflicts with 0.13: [C ]C jump between multicursors
        comment = { suffix = '' },
        -- conflicts with builtin visual [n ]n [N ]N (treesitter node selection)
        treesitter = { suffix = '' },
        file = { suffix = '' },
        window = { suffix = '' },
        yank = { suffix = '' },
      })
    end,
  },
}

-- autopairs
-- https://github.com/windwp/nvim-autopairs

---@module 'lazy'
---@type LazySpec
return {
  'windwp/nvim-autopairs',
  event = 'InsertEnter',
  opts = {},
  config = function(_, opts)
    local npairs = require('nvim-autopairs')
    npairs.setup(opts)

    local Rule = require('nvim-autopairs.rule')
    npairs.add_rule(Rule('<', '>', {'html', 'lua'}))
  end,
}

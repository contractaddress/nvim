return {
  'goolord/alpha-nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    local alpha = require 'alpha'
    local dashboard = require 'alpha.themes.dashboard'

    dashboard.section.header.val = {
      '',
      '',
      '',
      '',
      '',
      '   ██▓███   ██▓ ███▄    █   ▄████  █    ██ ',
      '  ▓██░  ██▒▓██▒ ██ ▀█   █  ██▒ ▀█▒ ██  ▓██▒',
      '  ▓██░ ██▓▒▒██▒▓██  ▀█ ██▒▒██░▄▄▄░▓██  ▒██░',
      '  ▒██▄█▓▒ ▒░██░▓██▒  ▐▌██▒░▓█  ██▓▓▓█  ░██░',
      '  ▒██▒ ░  ░░██░▒██░   ▓██░░▒▓███▀▒▒▒█████▓ ',
      '  ▒▓▒░ ░  ░░▓  ░ ▒░   ▒ ▒  ░▒   ▒ ░▒▓▒ ▒ ▒ ',
      '  ░▒ ░      ▒ ░░ ░░   ░ ▒░  ░   ░ ░░▒░ ░ ░ ',
      '  ░░        ▒ ░   ░   ░ ░ ░ ░   ░  ░░░ ░ ░ ',
      '            ░           ░       ░    ░     ',
      '',
    }

    dashboard.section.buttons.val = {
      dashboard.button('r', '󰄉 Recent files', ':Telescope oldfiles<CR>'),
      dashboard.button('f', '󰈞 Find file', ':Telescope find_files<CR>'),
      dashboard.button('g', '󰈬 Find text', ':Telescope live_grep<CR>'),
      dashboard.button('c', ' Config', ':Telescope find_files cwd=~/.config/nvim/<CR>'),
      dashboard.button('q', '󰅚 Quit', ':qa<CR>'),
      dashboard.button('l', '󱧘 Lazy', ':Lazy<CR>'),
    }

    -- Simple padding to center
    dashboard.section.footer = { type = 'text', val = '' }
    dashboard.config = {
      layout = {
        { type = 'padding', val = 10 },
        dashboard.section.header,
        { type = 'padding', val = 2 },
        dashboard.section.buttons,
        { type = 'padding', val = 2 },
        dashboard.section.footer,
      },
    }

    alpha.setup(dashboard.config)
  end,
}

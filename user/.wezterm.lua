local wezterm = require 'wezterm'
local config = {}

config.font = wezterm.font('JetBrainsMono Nerd Font')
config.font_size = 14.0

config.default_prog = { 'fish', '-l' }

return config

--- Flexoki Moon for galaxyline fork
--- https://github.com/NTBBloodbath/galaxyline.nvim
---
--- @usage
--- local highlights = require("flexoki.plugins.galaxyline")

local p = require('flexoki.palette')
local named = require('flexoki.named_colors')

return {
  bg = p.surface,
  fg = p.text,
  fg_alt = p.subtle,
  yellow = p[named.yellow],
  cyan = p[named.cyan],
  green = p[named.green],
  orange = p[named.orange],
  magenta = p[named.magenta],
  blue = p[named.blue],
  red = p[named.red],
}

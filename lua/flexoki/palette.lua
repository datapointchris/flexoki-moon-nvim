--- The palette of `config.options.variant`, with that variant's `config.options.palette`
--- overrides applied. A name `flexoki.variants` does not hold resolves to black.
local options = require('flexoki.config').options
local variants = require('flexoki.variants')

local name = variants[options.variant] and options.variant or 'black'
local palette = variants[name]

local overrides = {}
for key, value in pairs(options.palette and options.palette[name] or {}) do
  -- When an override names one of the variant's keys, it takes that key's color, as any color value does.
  overrides[key] = palette[value] or value
end

return vim.tbl_extend('force', palette, overrides)

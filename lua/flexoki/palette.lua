--- The palette of `config.options.variant`, with that variant's `config.options.palette`
--- overrides applied. A name `flexoki.variants` does not hold resolves to black.
local options = require('flexoki.config').options
local variants = require('flexoki.variants')

local name = variants[options.variant] and options.variant or 'black'
local overrides = options.palette and options.palette[name] or {}

return vim.tbl_extend('force', variants[name], overrides)

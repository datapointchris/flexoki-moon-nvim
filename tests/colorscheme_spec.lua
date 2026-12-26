-- Run: nvim --headless -u NONE -l tests/colorscheme_spec.lua

local repo_root = vim.fn.fnamemodify(debug.getinfo(1, 'S').source:sub(2), ':p:h:h')
vim.opt.runtimepath:prepend(repo_root)
local flexoki = require('flexoki')
local config = require('flexoki.config')

local failures = {}
local function check(name, ok)
  if not ok then
    table.insert(failures, name)
  end
  print((ok and 'ok   ' or 'FAIL ') .. name)
end

local variants = vim.tbl_keys(require('flexoki.variants'))
table.sort(variants)

local function palette_for(variant)
  config.extend_options({ variant = variant })
  package.loaded['flexoki.palette'] = nil
  return require('flexoki.palette')
end

local palettes = {}
for _, variant in ipairs(variants) do
  palettes[variant] = palette_for(variant)
end

-- A variant lacking base fails to load, since every blend mixes over it. Any other missing key
-- raises nothing, and the group reading it is set without that color.
local keys = {}
for _, palette in pairs(palettes) do
  for key in pairs(palette) do
    keys[key] = true
  end
end
for _, variant in ipairs(variants) do
  local missing = {}
  for key in pairs(keys) do
    if palettes[variant][key] == nil then
      table.insert(missing, key)
    end
  end
  table.sort(missing)
  local detail = #missing > 0 and (', missing ' .. table.concat(missing, ' ')) or ''
  check(variant .. ' carries every palette key its siblings carry' .. detail, #missing == 0)
end

local function normal_fg()
  return vim.api.nvim_get_hl(0, { name = 'Normal' }).fg
end

local function hex(color)
  return tonumber(color:sub(2), 16)
end

for _, variant in ipairs(variants) do
  vim.cmd('colorscheme flexoki-moon-' .. variant)
  check(variant .. ' sets colors_name to its colors/ file', vim.g.colors_name == 'flexoki-moon-' .. variant)
  check(variant .. ' paints Normal with its own text color', normal_fg() == hex(palettes[variant].text))
end

vim.cmd('hi clear')
vim.g.colors_name = nil
flexoki.setup({ variant = 'red' })
check('setup() records options and paints nothing', vim.g.colors_name == nil)

if vim.tbl_contains(variants, 'green') and vim.tbl_contains(variants, 'red') then
  flexoki.setup({ variant = 'red' })
  vim.cmd('colorscheme flexoki-moon-green')
  check('an explicit variant outranks setup({ variant })', vim.g.colors_name == 'flexoki-moon-green')
  check('the palette painted is the variant named', normal_fg() == hex(palettes.green.text))
end

flexoki.colorscheme('no-such-variant')
check('a variant flexoki.variants does not hold loads black', vim.g.colors_name == 'flexoki-moon-black')
check('and paints black', normal_fg() == hex(palettes.black.text))

flexoki.setup({ palette = { black = { text = '#123456' } } })
vim.cmd('colorscheme flexoki-moon-black')
check('setup({ palette }) overrides a key in the variant it names', normal_fg() == hex('#123456'))

if #failures > 0 then
  print('FAILED: ' .. table.concat(failures, ', '))
  vim.cmd('cquit')
end
print('all colorscheme tests passed')
vim.cmd('qall!')

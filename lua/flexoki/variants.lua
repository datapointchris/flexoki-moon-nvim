--- Flexoki's accents: `_one` is its 600 shade and `_two` its 400. Every variant but toddler
--- holds them unchanged.
---@enum (key) AccentColor
local flexoki_accents = {
  yellow_one = '#ad8301',
  red_one = '#af3029',
  orange_one = '#bc5215',
  magenta_one = '#a02f6f',
  blue_one = '#205ea6',
  cyan_one = '#24837b',
  purple_one = '#5e409d',
  green_one = '#66800b',
  yellow_two = '#d0a215',
  red_two = '#d14d41',
  orange_two = '#da702c',
  magenta_two = '#ce5d97',
  blue_two = '#4385be',
  cyan_two = '#3aa99f',
  purple_two = '#8b7ec8',
  green_two = '#879a39',
}

--- Black's keys beside the accents are the keys every variant sets for itself, so the
--- PaletteColor type is read from this table and the accents.
---@enum (key) BackgroundColor
local black_backgrounds = {
  _nc = '#1f1d30',
  base = '#100f0f',
  surface = '#1f1d2e',
  overlay = '#1c1b1a',
  muted = '#575653',
  subtle = '#878580',
  text = '#cecdc3',
  highlight_low = '#282726',
  highlight_med = '#343331',
  highlight_high = '#403e3c',
  green_zero = '#EDEECF',
}

---@alias PaletteColor AccentColor | BackgroundColor

--- A class with one indexed field, because lua-language-server finds no field through
--- table<PaletteColor, string>, so palette.base would read as undefined.
---@class Palette
---@field [PaletteColor] string

--- A variant holding Flexoki's accents, with its own backgrounds and text. 'error' refuses a
--- table that sets an accent, so a variant that changes one is written out whole.
local function with_flexoki_accents(backgrounds)
  return vim.tbl_extend('error', flexoki_accents, backgrounds)
end

--- Every variant's palette, keyed by the variant's name. This table owns the set of variants:
--- `colorscheme()` and `flexoki.palette` both resolve a name against it.
---@enum (key) Variant
local variants = {
  black = with_flexoki_accents(black_backgrounds),
  purple = with_flexoki_accents({
    _nc = '#14121f',
    base = '#12101d',
    surface = '#181620',
    overlay = '#1c1a25',
    muted = '#625f68',
    subtle = '#8f8a98',
    text = '#ddd8e8',
    highlight_low = '#1f1d2a',
    highlight_med = '#252330',
    highlight_high = '#2b2936',
    green_zero = '#EDEECF',
  }),
  green = with_flexoki_accents({
    _nc = '#0a140d',
    base = '#08120b',
    surface = '#101a13',
    overlay = '#151f18',
    muted = '#6b7d6e',
    subtle = '#8f8a98',
    text = '#ddd8e8',
    highlight_low = '#253426',
    highlight_med = '#2c3b2d',
    highlight_high = '#334235',
    green_zero = '#d6fadc',
  }),
  red = with_flexoki_accents({
    _nc = '#1a0f0d',
    base = '#18090b',
    surface = '#201315',
    overlay = '#251a1a',
    muted = '#8a6b60',
    subtle = '#b5967e',
    text = '#f0e8dd',
    highlight_low = '#3a2b28',
    highlight_med = '#42322e',
    highlight_high = '#4a3935',
    green_zero = '#ffeaec',
  }),
  -- Toddler sets every accent to its own color.
  toddler = {
    _nc = '#4a402f',
    base = '#2a1f16',
    surface = '#3c3426',
    overlay = '#464132',
    muted = '#726250',
    subtle = '#c4b199',
    text = '#d4c4a8',
    yellow_one = '#e1a100',
    red_one = '#ce291d',
    orange_one = '#cf980c',
    magenta_one = '#cb0036',
    blue_one = '#5586e6',
    cyan_one = '#1f554d',
    purple_one = '#664568',
    green_one = '#6da700',
    yellow_two = '#957209',
    red_two = '#dd634d',
    orange_two = '#d19812',
    magenta_two = '#ca1447',
    blue_two = '#3672da',
    cyan_two = '#4f7edc',
    purple_two = '#be0033',
    green_two = '#7eae0f',
    highlight_low = '#713d3a',
    highlight_med = '#693c4e',
    highlight_high = '#56415c',
    green_zero = '#fff2d8',
  },
}

return variants

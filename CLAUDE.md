# flexoki-moon-nvim

A Neovim colorscheme plugin holding dark variants of Flexoki. It is a fork of nuvic/flexoki-nvim,
which takes its structure from rose-pine/neovim. Each variant loads as
`:colorscheme flexoki-moon-<variant>`.

## The colorscheme name picks the variant

Each file in `colors/` is one line, `require('flexoki').colorscheme('<variant>')`.

- **`palette.lua` resolves the variant once, when it is required.** It reads
  `config.options.variant` at that moment and returns that variant's table from
  `lua/flexoki/variants.lua`, with the variant's `palette` overrides applied. When an override
  names one of the variant's keys, it takes that key's color. `colorscheme()` drops
  the cached module before it paints, so the name it sets and the palette it paints agree.
- **`setup()` records options and applies nothing.** A `colors/` file calling it in place of
  `colorscheme()` loads no highlights.
- **An explicit variant outranks `setup({ variant = ... })`.** `dark_variant` and `light_variant`
  act only through a call to `colorscheme()` with no argument, and no `colors/` file makes one.
  `variant` acts there too. It also picks the palette for a module that requires `flexoki.palette`
  before any `:colorscheme`. So `:colorscheme flexoki-moon-black` ignores `vim.o.background`.
- **`colorscheme(<variant>)` writes the variant into `config.options`.** After any
  `:colorscheme flexoki-moon-*`, a no-argument call reuses that variant instead of resolving
  `"auto"`.

`vim.g.colors_name` is `flexoki-moon-<variant>`, the name of the `colors/` file that applies it.
`:colorscheme` cannot reload a name with no file behind it. `colorscheme()` and `palette.lua` both
resolve a name `variants.lua` does not hold to black, so the name set and the palette painted agree.

## Every variant is dark

Every palette's `base` is a dark color, toddler's included. With `variant = "auto"`, a light
`background` resolves to `light_variant`, which defaults to toddler, so it still gets a dark
scheme. The fork carries none of Flexoki's light palette.

## A variant is a palette table and a colors file

Adding one takes two edits:

- a table in `lua/flexoki/variants.lua`, carrying every key its siblings carry;
- `colors/flexoki-moon-<name>.lua`, the same line as its siblings.

The `Variant` type is the keys of that table, so it needs no edit of its own.

A missing `base` raises an error when the variant loads, because every blend mixes over it. Any
other missing key raises none, and a group reading it is set without that color.

Two keys look unused and are not:

- **`none` is how the string `"NONE"` resolves.** `utilities.parse_color` lowercases a value before
  comparing it with `"NONE"`, so the comparison never matches and the lookup lands on
  `palette.none`.
- **`_nc` is the inactive-window background** that `dim_inactive_windows` switches to.

Variants other than toddler hold Flexoki's accents unchanged and differ in the rest. `_one` is
Flexoki's 600 shade and `_two` its 400. Syntax groups read the `_two` accents, and the colored git
groups default to `_one`.

## Highlights live in one table, grouped by plugin

`set_highlights()` in `lua/flexoki.lua` builds every group. Plugin support takes two forms:

- A plugin that reads highlight groups gets entries in `default_highlights`, under a comment
  naming its `owner/repo`.
- A plugin that takes its colors from Lua gets a module in `lua/flexoki/plugins/`. `bufferline.lua`,
  `markid.lua`, `obsidian.lua` and `toggleterm.lua` return what their plugin's `setup()` takes, and
  their headers show the call. `galaxyline.lua` returns a table of named colors, and its header
  shows only the `require`. Lualine themes sit in `lua/lualine/themes/`, the path lualine resolves
  a theme name against.

Except for `toggleterm.lua`, those modules and the lualine themes read `flexoki.palette` when first
loaded, so each holds the variant active then. `toggleterm.lua` returns only links to highlight
groups, so it holds no variant.

**A color asked for by name reads `lua/flexoki/named_colors.lua`.** The terminal's ANSI slots, the
per-color groups of which-key, mini.icons and rainbow-delimiters, and the galaxyline table each
index the palette through it. A new name, or a name painting another key, is one edit there.

**`blend` is a color mix computed here.** A group carrying `blend = N` and a `bg` has its `bg`
replaced by that color mixed N percent over `palette.base`, or over `blend_on` where the group sets
one. Tinted backgrounds are written that way: the full-strength accent as `bg`, the strength as
`blend`. `blend_on` takes whatever `bg` takes: a palette key, a hex value or a Neovim color name.
A `blend` that has mixed is dropped before `nvim_set_hl`. `blend_on` is always dropped: it is this
scheme's own key, and `nvim_set_hl` raises on it. Neovim reads `blend` as the group's transparency
in floats and the popup menu, so a group with `blend` and no `bg` keeps it and gets exactly that.

**`styles.transparency` clears backgrounds group by group.** It overlays `transparency_highlights`
on the defaults. A new group with a `bg` keeps it in transparent mode unless it is listed there or
built with `make_border()`, which clears its own.

## The commit hook loads every variant, and CI loads none

`tests/colorscheme_spec.lua` loads each variant in `variants.lua` through its `colors/` file, in a
headless Neovim with no user config. A variant with no file there fails it. The commit hook runs it
whenever a Lua file changes. It holds the rules above:

- each variant carries every palette key its siblings carry;
- `:colorscheme` sets `colors_name` and paints that variant's `text` as `Normal`;
- `setup()` paints nothing, and an explicit variant outranks `setup({ variant })`;
- a variant `variants.lua` does not hold loads black.

```sh
nvim --headless -u NONE -l tests/colorscheme_spec.lua
```

CI runs a fixed list of lint hooks that excludes this one, so a broken variant passes CI.

StyLua has no config file here. It takes its two-space indent, 140 columns and single quotes from
`.editorconfig`.

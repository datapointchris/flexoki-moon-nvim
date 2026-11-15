<h1 align="center">Flexoki Moon - Custom Variants</h1>

> Flexoki is an inky color scheme for prose and code. Flexoki is designed for reading and writing on digital screens. It is inspired by analog printing inks and warm shades of paper

This fork provides dark variants of the Flexoki colorscheme for Neovim. `:colorscheme flexoki-moon-<Tab>` lists them.

**Credits:**

- Original Flexoki colorscheme by [Steph Ango](https://stephango.com/flexoki)
- Neovim implementation by [nuvic/flexoki-nvim](https://github.com/nuvic/flexoki-nvim)
- Based on the excellent [rose-pine/neovim](https://github.com/rose-pine/neovim) structure

This fork is available for anyone who finds the variants useful.

## Getting started

Install using your favourite plugin manager:

**lazy.nvim**

```lua
{ "datapointchris/flexoki-moon-nvim" }
```

**paq-nvim**

```lua
{ "datapointchris/flexoki-moon-nvim" }
```

## Gallery

**Flexoki Moon Black**

![flexoki-moon](https://github.com/user-attachments/assets/f29beed6-6cf8-48d3-90cb-b4a10f00e373)

## Options

> [!IMPORTANT]
> Configure options _before_ setting colorscheme.

`:colorscheme flexoki-moon-<variant>` loads that variant whatever `vim.o.background` is. `:colorscheme flexoki-moon-<Tab>` lists the variants.

Only `require("flexoki").colorscheme()`, called with no argument while `variant` is `"auto"`, reads the background. It loads `dark_variant` on a dark background and `light_variant` on a light one. After any `:colorscheme flexoki-moon-<variant>`, a no-argument call loads that variant again. Every variant has a dark background, toddler's included.

Color values accept named colors from the palette, e.g. "cyan_two", Neovim's color names, e.g. "salmon", or valid hex, e.g. "#fa8072".

Every option and its default is declared in [`lua/flexoki/config.lua`](lua/flexoki/config.lua). `setup()` merges what you pass over those defaults, nested tables included, so pass only what you change:

```lua
require("flexoki").setup({
    dim_inactive_windows = true,

    styles = {
        italic = true,
    },

    groups = {
        border = "subtle",
    },

    palette = {
        -- Override the builtin palette per variant
        -- black = {
        --     base = '#100f0f',
        --     overlay = '#1c1b1a',
        -- },
    },

    highlight_groups = {
        -- Comment = { fg = "subtle" },
        -- VertSplit = { fg = "muted", bg = "muted" },
    },

    before_highlight = function(group, highlight, palette)
        -- Disable all undercurls
        -- if highlight.undercurl then
        --     highlight.undercurl = false
        -- end
        --
        -- Change palette colour
        -- if highlight.fg == palette.blue_two then
        --     highlight.fg = palette.cyan_two
        -- end
    end,
})

vim.cmd("colorscheme flexoki-moon-black")
```

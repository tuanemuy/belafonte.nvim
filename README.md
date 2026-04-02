# belafonte.nvim

A warm, muted color theme for Neovim inspired by [Belafonte](https://github.com/idleberg/Zissou-iTerm2) by Jan T. Sott. Supports both dark and light variants.

### Dark

![Belafonte Dark](assets/belafonte-dark.png)

### Light

![Belafonte Light](assets/belafonte-light.png)

## Features

- Dark (Night) and Light (Day) variants
- Treesitter highlight support
- LSP semantic token support
- Built-in terminal colors
- Plugin support: Telescope, nvim-cmp, GitSigns, indent-blankline, Lazy.nvim, Mason

## Requirements

- Neovim >= 0.9.0
- `termguicolors` enabled

## Installation

### lazy.nvim

```lua
{
  "tuanemuy/belafonte.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd("colorscheme belafonte")
  end,
}
```

### mini.deps

```lua
MiniDeps.add({ source = "tuanemuy/belafonte.nvim" })
vim.cmd("colorscheme belafonte")
```

### pckr.nvim

```lua
{ "tuanemuy/belafonte.nvim",
  config = function()
    vim.cmd("colorscheme belafonte")
  end,
}
```

### rocks.nvim

```vim
:Rocks install belafonte.nvim
```

Then in your config:

```vim
colorscheme belafonte
```

### vim-plug

```vim
Plug 'tuanemuy/belafonte.nvim'
```

Then in your config:

```vim
colorscheme belafonte
```

### packer.nvim

```lua
use {
  "tuanemuy/belafonte.nvim",
  config = function()
    vim.cmd("colorscheme belafonte")
  end,
}
```

## Configuration

`setup()` is optional. Call it before `colorscheme belafonte` only if you need to change defaults:

```lua
require("belafonte").setup({
  variant = "auto",        -- "auto" | "dark" | "light"
  terminal_colors = true,  -- set terminal ANSI colors
})
vim.cmd("colorscheme belafonte")
```

When `variant` is set to `"auto"`, the theme follows `vim.o.background`. You can switch between variants at runtime:

```vim
:set background=dark
:set background=light
```

## Palette

| Color | Hex | Role |
|-------|---------|------|
| ![#20111b](https://placehold.co/16x16/20111b/20111b) | `#20111b` | Black / Dark background |
| ![#45373c](https://placehold.co/16x16/45373c/45373c) | `#45373c` | Dark gray / Light foreground |
| ![#5e5252](https://placehold.co/16x16/5e5252/5e5252) | `#5e5252` | Muted gray / Comments |
| ![#968c83](https://placehold.co/16x16/968c83/968c83) | `#968c83` | Warm gray / Dark foreground |
| ![#d5ccba](https://placehold.co/16x16/d5ccba/d5ccba) | `#d5ccba` | Beige / Light background |
| ![#be100e](https://placehold.co/16x16/be100e/be100e) | `#be100e` | Red / Keywords, statements (dark) |
| ![#a4302a](https://placehold.co/16x16/a4302a/a4302a) | `#a4302a` | Red / Keywords, statements (light) |
| ![#858162](https://placehold.co/16x16/858162/858162) | `#858162` | Olive / Strings, green (dark) |
| ![#6a6338](https://placehold.co/16x16/6a6338/6a6338) | `#6a6338` | Olive / Strings, green (light) |
| ![#eaa549](https://placehold.co/16x16/eaa549/eaa549) | `#eaa549` | Gold / Functions, types (dark) |
| ![#ab6a10](https://placehold.co/16x16/ab6a10/ab6a10) | `#ab6a10` | Gold / Functions, types (light) |
| ![#426a79](https://placehold.co/16x16/426a79/426a79) | `#426a79` | Teal / Imports, modules (dark) |
| ![#3a6980](https://placehold.co/16x16/3a6980/3a6980) | `#3a6980` | Teal / Imports, modules (light) |
| ![#97522c](https://placehold.co/16x16/97522c/97522c) | `#97522c` | Burnt orange / Constants (dark) |
| ![#9e4d22](https://placehold.co/16x16/9e4d22/9e4d22) | `#9e4d22` | Burnt orange / Constants (light) |
| ![#989a9c](https://placehold.co/16x16/989a9c/989a9c) | `#989a9c` | Cool gray / Operators (dark) |
| ![#6a7279](https://placehold.co/16x16/6a7279/6a7279) | `#6a7279` | Cool gray / Operators (light) |

## Development

This project uses Nix Flakes for a reproducible development environment.

```sh
nix develop
selene lua/ colors/          # lint
stylua --check lua/ colors/  # format check
stylua lua/ colors/          # auto format
bash extras/generate-images.sh  # regenerate preview images
```

## Credits

Color palette by [Jan T. Sott](https://github.com/idleberg) — originally part of the [Zissou](https://github.com/idleberg/Zissou-iTerm2) theme collection (CC BY-SA 4.0).

## License

CC BY-SA 4.0

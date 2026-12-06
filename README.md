# Vespers for Vim & Neovim

![Vespers preview](preview.png)

A warm, candlelit dark colorscheme for **Neovim** and **Vim 8/9**, strictly built from the [Vespers for Omarchy](https://github.com/jpo/omarchy-vespers-theme) palette.

Near-black warm stone (`#1B1B17`) anchors the editor, candle ivory (`#E8DEC7`) keeps code crisp, and aged brass (`#C8A36D`) marks focus. Incense blue, olive sage, vesper violet, burnished copper, and ember red carry through syntax, diagnostics, and UI plugins.

## Features

- **Hybrid Lua + Vimscript**: Full Lua theme engine for Neovim (`setup()`, Treesitter, LSP semantic tokens, and rich plugin integrations) plus a complete standalone Vim 8/9 colorscheme in `colors/vespers.vim` with truecolor and 256-color (`cterm`) support.
- **Strict palette fidelity**: Every color and derived blended surface comes directly from `omarchy-vespers-theme/colors.toml`.
- **Configurable**: Transparent backgrounds, dim inactive windows, italic/bold style toggles, terminal ANSI colors, and `on_colors` / `on_highlights` callbacks.
- **Statusline themes included**: Built-in themes for **Lualine** (Neovim) and **Lightline** (Vim).

## Installation

### Neovim (`lazy.nvim`)

```lua
{
  "jpo/vim-vespers-theme",
  name = "vespers",
  lazy = false,
  priority = 1000,
  opts = {
    -- See Configuration below
  },
  config = function(_, opts)
    require("vespers").setup(opts)
    vim.cmd.colorscheme("vespers")
  end,
}
```

### Vim (`vim-plug`)

```vim
Plug 'jpo/vim-vespers-theme'
```

Then in your `~/.vimrc`:

```vim
set termguicolors
colorscheme vespers
```

### Native packages (Vim 8+ / Neovim)

```bash
# Neovim
git clone https://github.com/jpo/vim-vespers-theme.git \
  ~/.local/share/nvim/site/pack/themes/start/vim-vespers-theme

# Vim
git clone https://github.com/jpo/vim-vespers-theme.git \
  ~/.vim/pack/themes/start/vim-vespers-theme
```

## Configuration

### Neovim (Lua)

Call `setup()` before `colorscheme vespers` (all options shown with their defaults):

```lua
require("vespers").setup({
  transparent = false,     -- Do not set background color on Normal/floats/sidebars
  terminal_colors = true,  -- Configure vim.g.terminal_color_0..15
  dim_inactive = false,    -- Dim inactive windows with dark_background (#151512)
  styles = {
    comments = { italic = true },
    keywords = { italic = false },
    functions = {},
    variables = {},
    types = {},
    strings = {},
    sidebars = "dark",     -- "dark", "transparent", or "normal"
    floats = "dark",       -- "dark", "transparent", or "normal"
  },
  on_colors = function(colors)
    -- Override palette colors before highlights are built
  end,
  on_highlights = function(highlights, colors)
    -- Override or add highlight groups
  end,
})

vim.cmd.colorscheme("vespers")
```

### Vim (and shared Vim/Neovim `vimrc`)

Set globals before `colorscheme vespers` (Neovim reads these as baseline defaults too):

```vim
let g:vespers_transparent     = 0  " 1 for transparent background
let g:vespers_dim_inactive    = 0  " 1 to dim inactive windows
let g:vespers_italic_comments = 1  " 0 to disable italic comments
let g:vespers_italic_keywords = 0  " 1 to enable italic keywords
let g:vespers_terminal_colors = 1  " 0 to skip setting terminal ANSI colors

colorscheme vespers
```

## Statusline Themes

### Lualine (Neovim)

```lua
require("lualine").setup({
  options = {
    theme = "vespers",
  },
})
```

### Lightline (Vim)

```vim
let g:lightline = {
      \ 'colorscheme': 'vespers',
      \ }
```

## Supported Plugins

**Neovim**: Treesitter, LSP Semantic Tokens, Diagnostics, Telescope, FzfLua, GitSigns, blink.cmp, nvim-cmp, mini.nvim, WhichKey, Lazy.nvim, Oil.nvim, Trouble.nvim, Neo-tree, NvimTree, IndentBlankline (v2 & v3), Flash, Leap, Snacks.nvim, Noice, nvim-notify, RenderMarkdown, TreesitterContext, Navic, nvim-dap & dap-ui, Mason, Alpha, Dashboard, Lualine.

**Vim**: GitGutter, vim-signify, ALE, CoC, NERDTree, Lightline.

## Palette

| Role | Hex | Usage |
| :--- | :--- | :--- |
| `background` | `#1B1B17` | Primary editor background |
| `dark_background` | `#151512` | Floats, sidebars, statusline, dimmed windows |
| `darker_background` | `#10110F` | Deep frame, inactive statusline, tabline fill |
| `lighter_background` | `#2A2820` | CursorLine, ColorColumn, active tab |
| `selection` | `#50412E` | Visual selection, PmenuSel, MatchParen |
| `foreground` | `#E8DEC7` | Primary text, identifiers, variables |
| `light_foreground` | `#BFB39A` | Parameters, operators, brackets |
| `bright_foreground` | `#FFF2D8` | Emphasized text, selection foreground |
| `muted` | `#968D7B` | Comments, delimiters, inactive UI |
| `accent` / `yellow` | `#C8A36D` | Types, classes, titles, warnings, focus accent |
| `orange` | `#D7976D` | Numbers, constants, booleans, specials |
| `red` | `#DD8877` | Errors, deletions, `return`/exceptions, builtins, tags |
| `green` | `#A9B185` | Strings, diff additions |
| `cyan` | `#97B7AE` | Properties, fields, hints, URLs |
| `blue` | `#94ADBA` | Functions, methods, directories, info |
| `magenta` | `#BCA1B1` | Keywords, statements, control flow |
| `brown` | `#876A4E` | Subtle borders, scrollbars, markdown hashes |

## Testing

Run the headless Neovim and Vim verification suite:

```bash
./tests/run.sh
```

The test suite verifies loading, WCAG AA contrast ratios, user options, terminal ANSI colors, Lualine/Lightline themes, and exact palette parity between Lua and Vimscript.

## License

[MIT](LICENSE)

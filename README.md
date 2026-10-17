# Batsignal.nvim

A Neovim adaptation of the Batsignal theme, with dark and light variants.

![Batsignal screenshot](screenshot.png)

## Usage

- Dark: `:colorscheme batsignal`
- Light: `:colorscheme batsignal-light`

Enable true-color rendering in your configuration:

```lua
vim.opt.termguicolors = true
```

## Compatibility

- Neovim **0.10 or newer** is the supported baseline. The current implementation
  has been exercised on Neovim **0.12.6**; older supported versions have not been
  runtime-verified.
- Use a terminal with true-color support. There is no separately tuned 256-color
  palette.
- Classic syntax, Tree-sitter captures, and LSP semantic tokens share semantic
  roles. The theme does not install parsers, queries, language servers, or plugins.
- Generic captures cover web languages, Go, Rust, C/C++, Clojure, OCaml, Haskell,
  Python, JSON, TOML, and YAML. Actual highlighting depends on the syntax runtime,
  parser queries, and language server in your configuration.

## Design

This is an adaptation rather than a pixel-for-pixel copy of the VS Code theme.
The dark variant uses the original's pure black background, subtle `#060606`
cursor line, and `#222222` selection, while retaining orange keywords. The light
variant retains a white background and muted olive functions. Comments, code
accents, and diagnostics are adjusted for readability.

Both variants use one highlight implementation with separate palettes. Equivalent
HTML/JSX tags and classic/Tree-sitter punctuation use the same semantic styles.
Rainbow delimiters use seven distinct grayscale levels rather than rainbow hues.
Terminal ANSI colors remain independent of syntax colors: the dark ANSI palette
is grayscale, while the light ANSI palette is saturated, following the source theme.

## Installation

### Lazy.nvim

```lua
{
  "hafidbuilds/batsignal.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("batsignal")
  end,
}
```

### packer.nvim

```lua
use {
  "hafidbuilds/batsignal.nvim",
  config = function()
    vim.cmd.colorscheme("batsignal")
  end,
}
```

### vim-plug

```vim
Plug 'hafidbuilds/batsignal.nvim'

colorscheme batsignal
```

### paq-nvim

```lua
require("paq")({
  { "hafidbuilds/batsignal.nvim" },
})

vim.cmd.colorscheme("batsignal")
```

### dein.vim

```vim
call dein#add('hafidbuilds/batsignal.nvim')

colorscheme batsignal
```

## Plugin highlight coverage

The integrations below provide explicit mappings for selected highlight groups,
not exhaustive styling of every feature or plugin version. Unlisted groups retain
Neovim or plugin defaults. Mapped groups are reapplied when switching colorschemes;
plugin default highlights do not override them. Plugins that explicitly overwrite
highlights, or use private highlight namespaces, can still supply their own styles.

| Category | Plugins |
| --- | --- |
| UI and buffers | Aerial, alpha-nvim, barbar, bufferline, dashboard-nvim |
| Completion and AI | nvim-cmp, blink.cmp, codeium, copilot, supermaven |
| Search and motion | telescope.nvim, fzf-lua, hop, leap, sneak, flash |
| Git | gitsigns.nvim, vim-gitgutter, neogit, octo.nvim |
| File tree and nav | nvim-tree.lua, neo-tree.nvim, nvim-navic |
| Indentation and scroll | indent-blankline.nvim, indentmini.nvim, nvim-scrollbar |
| Notifications and UX | noice.nvim, nvim-notify, lspsaga.nvim, trouble.nvim |
| Testing and docs | neotest, vim-illuminate, render-markdown.nvim, vimwiki |
| Misc | mini.* suite, which-key.nvim, yanky.nvim, rainbow-delimiters.nvim |

## Verification

Run the highlight regression checks from the repository root:

```sh
nvim --headless -u NONE -l tests/theme.lua
```

The checks cover variant switching, tab states, completion deprecation and ghost
text, syntax-preserving Markdown backgrounds, delimiter nesting levels, equivalent
syntax roles, and contrast thresholds. They do not require any plugins or parsers.

Additional runtime smoke verification on Neovim 0.12.6 exercised JavaScript,
TypeScript, TSX, HTML, CSS, Go, Rust, C, Python, JSON, TOML, and YAML with installed
Tree-sitter parsers and queries. C++, Clojure, OCaml, and Haskell were checked with
classic syntax comment fallbacks, not full Tree-sitter or live LSP sessions.

## Attribution

This is a Neovim port of the Batsignal VS Code theme by Nate W.  
Original theme: https://github.com/natew/batsignal  
License: see `LICENSE` for upstream terms.

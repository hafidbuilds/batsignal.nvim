# Batsignal.nvim

A Neovim port of the Batsignal theme.

![Batsignal screenshot](screenshot.png)

## Usage

- Dark: `:colorscheme batsignal`
- Light: `:colorscheme batsignal-light`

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

## Supported plugins

Aerial, alpha-nvim, barbar, bufferline, dashboard-nvim
nvim-cmp, blink.cmp, codeium, copilot, supermaven
telescope.nvim, fzf-lua, hop, leap, sneak, flash
gitsigns.nvim, vim-gitgutter, neogit, octo.nvim
nvim-tree.lua, neo-tree.nvim, nvim-navic
indent-blankline.nvim, indentmini.nvim, nvim-scrollbar
noice.nvim, nvim-notify, lspsaga.nvim, trouble.nvim
neotest, vim-illuminate, render-markdown.nvim, vimwiki
mini.* suite, which-key.nvim, yanky.nvim, rainbow-delimiters.nvim

## Attribution

This is a Neovim port of the Batsignal VS Code theme by Nate W.  
Original theme: https://github.com/natew/batsignal  
License: see `LICENSE` for upstream terms.

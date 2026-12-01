# dusk.nvim

A cohesive three-variant Neovim colorscheme family built around Treesitter-first semantic highlighting, calm contrast, and clean 1px UI chrome.

## Variants

### `dusk-distilled`

Minimal 2-hue dark palette on `#1c2025`: neutral alabaster `#eceef0` text, cool steel-slate `#9aa6b8` keywords, deep sunset crimson `#d16872` definitions & types, and warm honey-amber `#d6a465` strings & literals.

![dusk-distilled](assets/dusk-distilled.jpg)

### `dusk-dawn`

Minimal 2-hue light palette on neutral stone paper `#eceef0`: near-black `#0b0d11` ink (bold keywords), bold royal purple `#59269e` definitions & types, and rich burnt amber-orange `#853706` strings & literals.

![dusk-dawn](assets/dusk-dawn.jpg)

### `dusk`

Classic full-detail dark palette on `#1c2025` with soft pastel syntax accents across keywords, functions, types, strings, and constants.

![dusk](assets/dusk.jpg)

## Installation

### Native `vim.pack` (Neovim 0.12+)

```lua
vim.pack.add({
	"https://github.com/tea-baron/dusk.nvim",
})

vim.cmd.colorscheme("dusk-distilled")
```

### `lazy.nvim`

```lua
{
	"tea-baron/dusk.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		-- Optional: require("dusk").setup({ ... })
		vim.cmd.colorscheme("dusk-distilled")
	end,
}
```

### `vim-plug`

```vim
call plug#begin()
Plug 'tea-baron/dusk.nvim'
call plug#end()

colorscheme dusk-distilled
```

## Configuration

No `setup()` call is required — `:colorscheme dusk`, `:colorscheme dusk-distilled`, and `:colorscheme dusk-dawn` work out of the box.

```lua
require("dusk").setup({
	-- Keep embedded terminal highlights & ANSI palette dark even in `dusk-dawn` (default: true).
	dark_terminal = true,
	-- Optional hook to tweak highlight definitions before they are applied.
	overrides = function(highlights, palette)
		-- highlights.Comment = { fg = palette.grey, italic = false }
	end,
})

vim.cmd.colorscheme("dusk-distilled")
```

## Plugin Support

Includes tailored highlight groups for Treesitter, LSP diagnostics & virtual lines, `snacks.nvim`, `blink.cmp`, `mini.icons`, `flash.nvim`, `which-key.nvim`, `multicursor.nvim`, `differentiator.nvim`, `markings.nvim`, `databased.nvim`, and `replacement.nvim`.

## License

MIT

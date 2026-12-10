# mavenblack.nvim

MavenBlack is a very dark colorscheme with a neon green accent

## Install with lazy.nvim

Add the repository to your Lazy plugin specs:

```lua
{
  "mavenried/mavenblack.nvim",
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("mavenblack")
  end,
}
```

No `setup()` call or plugin dependencies are required.

You can also load the theme directly after the plugin is installed:

```lua
vim.cmd.colorscheme("mavenblack")
```

## Palette

| Role     | Color     | Use                            |
| -------- | --------- | ------------------------------ |
| `base00` | `#000000` | Main background                |
| `base01` | `#000000` | Menus and editor chrome        |
| `base02` | `#333333` | Selection                      |
| `base03` | `#666666` | Comments and muted text        |
| `base04` | `#b8b8b8` | Secondary foreground           |
| `base05` | `#d8d8d8` | Main foreground                |
| `base06` | `#e8e8e8` | Bright foreground              |
| `base07` | `#f8f8f8` | Brightest foreground           |
| `base08` | `#ab4642` | Variables, errors, deletions   |
| `base09` | `#dc9656` | Constants, numbers, warnings   |
| `base0A` | `#f7ca88` | Types, search, emphasis        |
| `base0B` | `#a1b56c` | Strings, additions             |
| `base0C` | `#86c1b9` | Escapes and special characters |
| `base0D` | `#7cafc2` | Functions, headings, info      |
| `base0E` | `#ba8baf` | Keywords                       |
| `base0F` | `#a16946` | Reserved accent                |

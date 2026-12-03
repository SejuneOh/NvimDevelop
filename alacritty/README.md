# Alacritty

Alacritty terminal configs, kept alongside the WezTerm setup as an alternative
terminal option.

## Layout

```
alacritty/
  windows/
    alacritty.toml   # Windows host, launches WSL Ubuntu zsh
  macos/
    alacritty.toml   # macOS host, native zsh (port of .wezterm.lua)
  README.md
```

A Linux config can be added under `alacritty/linux/` later.

## macOS

### Install location

Copy `macos/alacritty.toml` into:

```
~/.config/alacritty/alacritty.toml
```

Create the `~/.config/alacritty` folder first if it does not exist.

### Behavior

- Uses the native login shell (zsh) — no shell override needed on macOS.
- Ported from the repo's `.wezterm.lua`: zero window padding,
  `option_as_alt = "Both"` so the Option key acts as Alt for nvim `<A-hjkl>`
  mappings.
- Fully opaque (`opacity = 1.0`).
- `live_config_reload` is enabled under `[general]`, so saving the file applies
  changes without restarting Alacritty.
- Tabs/splits/workspaces are not built into Alacritty — pair it with
  [`zellij`](../zellij) (config included in this repo) or tmux for that.

### Theme

OneDark Warm, same palette as the Windows config. See
[Theme](#theme-1) under Windows for details. The WezTerm config still uses
Github Dark (Gogh), so the two terminals no longer share colors.

### Font

`D2CodingLigature Nerd Font Mono`, size 13 (Retina-tuned; the repo's WezTerm
default is 10). The `Mono` variant is used so Nerd Font icon glyphs render at a
single cell width. Alacritty does not render ligatures, but the font family
still matches the WezTerm setup and includes Hangul + Nerd Font icon glyphs.

## Windows

### Install location

Drop `windows/alacritty.toml` into:

```
%APPDATA%\alacritty\alacritty.toml
```

From WSL: `/mnt/c/Users/<USERNAME>/AppData/Roaming/alacritty/alacritty.toml`

Create the `alacritty` folder first if it does not exist.

### Behavior

- Launches `wsl.exe -d Ubuntu --cd ~` on startup, so the terminal drops
  straight into the WSL home directory using the default login shell (zsh).
- `live_config_reload` is enabled under `[general]`, so saving the file
  applies changes without restarting Alacritty.

### Theme

OneDark Warm, taken from the `warm` palette of
[`navarasu/onedark.nvim`](https://github.com/navarasu/onedark.nvim) so the
terminal matches the Neovim colorscheme.

- Background `#2f3033`, slightly lighter than the palette's `bg0`
  (`#2c2d30`) so it reads as gray rather than black. Neovim raises every
  background level (`bg_d`, `bg0`-`bg3`) by the same step and uses this value
  for `bg0`, so there is no seam between the shell and the editor.
- Foreground `#d0d3d8`, brighter than the palette's `fg` (`#b1b4b9`) for more
  contrast. Neovim overrides its `fg` to the same value.
- The 16 ANSI colors follow onedark.nvim's own terminal mapping
  (`lua/onedark/terminal.lua`), which reuses the normal colors for the bright
  variants. White uses the brighter foreground, and bright black uses
  `#9ea1a6` (Neovim's overridden `grey`, used for comments) instead of
  `#646568`, so dim shell text stays readable. The selection uses the raised
  `bg3` (`#43454a`), the same color as Neovim's visual selection.
- Red (`#e87882`) and magenta (`#c888dc`) are slightly brighter than the
  palette's so they keep a 4.5:1 contrast on the lighter background. Neovim
  overrides its `red` and `purple` to the same values.
- Fully opaque (`opacity = 1.0`, no blur).

### Font

`D2CodingLigature Nerd Font`, size 11. Same family as the WezTerm config
recommends. Picked because it includes:

- Korean glyphs (Hangul rendering)
- Nerd Font icon glyphs (file/folder/Git icons used by `nvim-web-devicons`,
  Powerlevel10k prompt segments, etc.)
- Programming ligatures (`==>`, `!=`, `=>`, ...)

If you prefer a different Nerd Font (JetBrainsMono Nerd Font, FiraCode Nerd
Font, ...), download it from <https://www.nerdfonts.com/font-downloads>,
install it on Windows, and swap the three `family = "..."` lines under
`[font.normal|bold|italic]`.

### Key bindings

| Key                | Action              |
| ------------------ | ------------------- |
| `Ctrl+V`           | Paste               |
| `Ctrl+Shift+V`     | Paste               |
| `Ctrl+Shift+C`     | Copy                |
| `Shift+Insert`     | Paste selection     |
| `Ctrl` + `+/-/0`   | Font size +/-/reset |

`Ctrl+C` is intentionally left as SIGINT (interrupt the running process).
Mouse-drag selection is auto-copied to the clipboard via
`selection.save_to_clipboard = true`, so most copy/paste flows do not need a
hotkey on the copy side.

### Window

- Opacity `0.95` with blur enabled
- 140 columns x 40 lines on launch
- 10,000 lines of scrollback

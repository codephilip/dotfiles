# theme — Command Cheatsheet

One command recolours Ghostty, Neovim, the prompt, fzf, bat, delta and k9s.

## The one to remember

```
theme pick       fuzzy picker with a live colour preview — enter switches
```

## Everyday

```
theme            which theme is active
theme list       every theme, with a one-line description
theme <name>     switch straight to one      e.g.  theme matrix
theme next       cycle to the next theme
theme show       swatches of the active theme
theme show <n>   swatches of any theme, without switching
```

## After switching

```
Ghostty          ⌘⇧,          reload config (no CLI reload exists)
Neovim           restart it
other shells     exec zsh     (the shell you switched in restarts itself)
```

## Trying Ghostty's ~800 built-in themes

```
theme try                 open Ghostty's own browser of every built-in
theme try "Outrun Electric"   preview one — Ghostty + prompt only
theme regen               end the preview, back to your theme
```

A preview does not touch Neovim, bat or k9s. To keep one properly, add it
as `theme/palettes/<name>.sh` — see docs/theming.md, "Adding a theme".

## The themes

```
Neon / hacker
  matrix            phosphor green on black (red + yellow kept for status)
  cyberpunk-icy     neon magenta, cyan and mint on void black
  cyberdyne         terminal green on deep cobalt
  blue-matrix       electric blue and neon green on graphite
  synthwave         neon pink, mint and gold on purple dusk
  outrun-electric   hot pink and electric blue on midnight indigo
  oxocarbon         IBM Carbon greys with cyan, blue and pink
  poimandres        mint, ice blue and pink on cool slate
  amber-crt         amber phosphor — looks only: diffs lose red/green

Everyday
  tokyonight        cool blue-violet on near-black   (default)
  catppuccin-mocha  warm, soft, low-contrast
  gruvbox           warm retro amber and olive on charcoal
  solarized-osaka   deep teal-black, Solarized accents
```

## If something looks wrong

```
theme regen      re-write every generated config for the active theme
theme help       this list, short form
theme commands   this cheat sheet (same as theme-commands)
```

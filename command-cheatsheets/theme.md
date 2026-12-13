# theme — Command Cheatsheet

One command recolours the terminal, editor and shell tools together —
or just the ones you name.

## Start here

```
theme pick                      choose from a list with a live preview, Enter to switch
theme                           what is active (and any tool on its own theme)
theme commands                  this sheet
```

## Switch everything

```
theme matrix                    every tool → matrix
theme next                      cycle to the next theme
theme list                      every theme, with a one-line description
theme show synthwave            a theme's colours, without switching
```

## Switch only some tools

```
theme matrix nvim               only Neovim → matrix
theme synthwave ghostty         only the terminal
theme oxocarbon ghostty nvim    any combination
theme pick nvim                 the picker, for one tool
theme reset nvim                put Neovim back on the shared theme
theme reset                     put every tool back
theme matrix                    (a plain switch also clears every override)
```

Tools you can name:

```
ghostty     the terminal
tmux        the status line, pane borders and messages (its COLOURS;
            for its LAYOUT — CPU, RAM, git…: tmux theme pick / tmux theme commands)
herdr       the agent workspace manager (reloads by itself)
alacritty   the fallback terminal
prompt      the starship prompt
shell       fzf, bat, the grey autosuggestions
nvim        the Neovim colorscheme
git         git diff colours (delta)
k9s         the Kubernetes TUI
```

## After switching

```
Ghostty       reloads by itself (⌘⇧, if it ever doesn't)
Neovim        restart it
other shells  exec zsh        (the shell you switched in restarts itself)
```

## More themes: Ghostty's ~800

```
theme find kanagawa             search them by name, with colour swatches
theme find                      ...or list all ~800
theme try                       browse them all — Ghostty's own live browser
theme try "Kanagawa Wave"       preview one: Ghostty + prompt ONLY
theme regen                     end the preview

theme add "Kanagawa Wave"       keep it as a full theme  → kanagawa-wave
theme kanagawa-wave             ...then use it like any other (Neovim too)
theme add "Builtin Dark" dark   choose the short name yourself
theme remove kanagawa-wave      delete one you added
```

What each one changes:

```
                    try "Name"      add "Name" + theme <name>
Ghostty             yes             yes
prompt              yes             yes
Neovim              no              yes (restart nvim)
fzf, bat, git, k9s  no              yes
undo with           theme regen     theme <other> / theme remove <name>
```

Where to look: `theme try` is the best preview (live, full screen, your font).
On the web: iterm2colorschemes.com — Ghostty's themes come from there.

## Neovim only, this session

```
Space u C       pick any installed colorscheme (~50); gone on restart
```

For a lasting Neovim-only change, use `theme <name> nvim` instead.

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

+ any you added with theme add   (theme list shows them all)
```

## If something looks wrong

```
theme regen         rewrite every generated config for the active theme(s)
THEME_NO_RELOAD=1   stop theme from reloading Ghostty
theme help          the short command list
```

`d7/0000/8787^[\` printed after a switch: Ghostty's colour reports, cut
short and leaked into the shell. `theme` now swallows them, and tmux waits
long enough for them (escape-time 50). If you still see it, press
Ctrl-C to clear the line and `prefix R` to reload tmux.

Docs: ~/.config/docs/theming.md

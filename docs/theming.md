# Theming

One palette drives the terminal, shell prompt, fzf, Neovim, `bat` and
`delta`. Switching it is one command:

```console
$ theme list
  amber-crt          monochrome amber phosphor, retro terminal
  blue-matrix        electric blue and neon green on graphite
  catppuccin-mocha   warm, soft, low-contrast
  cyberdyne          terminal green on deep cobalt
  cyberpunk-icy      neon magenta, cyan and mint on void black
  gruvbox            warm retro amber and olive on charcoal
  matrix             phosphor green on black, real red and amber for status
  outrun-electric    hot pink and electric blue on midnight indigo
  oxocarbon          IBM Carbon greys with cyan, blue and pink
  poimandres         mint, ice blue and pink on cool slate
  solarized-osaka    deep teal-black, Solarized accents (devaslife)
  synthwave          neon pink, mint and gold on purple dusk
● tokyonight         cool blue-violet on near-black

$ theme solarized-osaka
✓ switched to Solarized Osaka
ghostty: ⌘⇧, to reload   nvim: restart   zsh: exec zsh
```

| Command | Does |
| --- | --- |
| `theme` | print the active theme name |
| `theme list` | all themes, active one marked |
| `theme pick` | fuzzy-pick with fzf; the preview shows each palette's swatches and a mock prompt and diff in its real colours |
| `theme show [name]` | a palette as colour swatches (the active one by default) |
| `theme <name>` | switch |
| `theme next` | cycle to the next one |
| `theme regen` | re-emit the generated files without switching; also ends a `try` |
| `theme try [Name]` | preview one of Ghostty's ~800 built-in themes; no name opens Ghostty's own browser |

!!! note "`theme try` is a preview, not a switch"
    It changes only Ghostty and the prompt. The prompt moves to the `ansi`
    palette, which names terminal colour slots instead of hex, so it follows
    whatever Ghostty shows. Neovim, bat and k9s stay on the current theme.
    `theme` prints the theme name with "(Ghostty previewing: …)" while a
    preview is up; `theme regen` ends it. A theme worth keeping should
    become a `palettes/<name>.sh` so everything follows it.

### The neon / hacker set

| Theme | Neovim | Note |
| --- | --- | --- |
| `cyberpunk-icy`, `cyberdyne`, `blue-matrix` | cyberdream.nvim | one neon scheme shared by three terminal themes |
| `synthwave`, `outrun-electric` | fluoromachine.nvim | its `fluoromachine` and `retrowave` variants; `glow` off, it paints backgrounds |
| `oxocarbon` | oxocarbon.nvim | no transparency option; `theme.clear_background()` does it |
| `poimandres` | poimandres.nvim | |
| `matrix`, `amber-crt` | mini.base16 | built from the palette file itself, so the editor matches Ghostty exactly |

These use `bat`'s `ansi` theme, which draws with the terminal's own colours.

Several of Ghostty's bundled versions were broken and are fixed in the
palette files, each of which says why: Oxocarbon's ANSI slots are scrambled
(its red is cyan), Synthwave Everything sets black and bright black to
white, Poimandres' bright black equals its foreground, and the stock Matrix
foreground is too dim to read. `matrix` is hand-tuned so red, yellow and teal
still carry meaning. `amber-crt` is monochrome on purpose: diffs and git status
lose their colour there.

## The look

The thing that makes this feel like glass is not the colour scheme — it is
**blur plus padding plus transparency all the way down the stack**. Any one
of them alone looks unfinished.

- `background-opacity = 0.86` with `background-blur = macos-glass-regular`
  in `ghostty/config`
- 14pt / 12pt window padding, and `macos-titlebar-style = hidden`
- every Neovim colorscheme set `transparent`, including `sidebars` and
  `floats`
- fzf's `bg:-1` and `gutter:-1`, so it does not paint an opaque panel
- tmux's `bg=default` on every style, so the status line has no bar

Miss the last three and you get a blurred window with opaque rectangles
floating on it.

!!! note "Alacritty matches, minus the glass material"
    Alacritty uses the same `0.86` opacity with `window.blur = true`, the
    same plain blur as Ghostty's shared setting. What it can't do is
    Ghostty's macOS 26 `macos-glass-*` material, which is why Ghostty
    stays the daily driver. Both track the same palette, so moving between
    them is not a visual jump.

## How it fits together

`theme/palettes/<name>.sh` is the single source of truth: a sourceable file
of `THEME_*` variables. Everything else either reads it or is generated
from it.

```text
theme/
  current              ← the active theme's name (tracked in git)
  palettes/
    tokyonight.sh      ← source of truth
    solarized-osaka.sh
    catppuccin-mocha.sh
    gruvbox.sh
    …                  ← one file per theme
```

**Generated** by `scripts/theme` — gitignored, never hand-edit:

| File | Consumed by |
| --- | --- |
| `ghostty/theme.conf` | `config-file = ?theme.conf` in `ghostty/config` |
| `alacritty/theme-current.toml` | `[general] import` in `alacritty.toml` |
| `git/theme.gitconfig` | `[include]` at the bottom of `git/gitconfig` |
| `starship-current.toml` | `$STARSHIP_CONFIG`, set in `.zshrc` |
| `k8s/k9s/skins/theme-current.yaml` | `ui.skin: theme-current` in `k8s/k9s/config.yaml` |

**Read at startup** by the tool itself:

| Tool | Reads | Picks up a switch |
| --- | --- | --- |
| zsh | sources `current` + the palette; derives `BAT_THEME`, `FZF_DEFAULT_OPTS` | the `theme` shell function re-execs; other open shells need `exec zsh` |
| starship | `starship-current.toml`, whose `palette` line names the theme | next prompt, automatically |
| Neovim | `lua/config/theme.lua` reads `current` | restart |
| Ghostty | the generated `theme.conf` | ⌘⇧, (no CLI reload exists) |
| git / bat | the generated `theme.gitconfig` | next invocation |
| k9s | the generated skin, via `K9S_CONFIG_DIR` | restart |

!!! warning "k9s needs `K9S_CONFIG_DIR`"
    k9s ignores XDG on macOS and looks in `~/Library/Application Support/k9s`,
    so without the export in `.zshrc` it reads neither the config nor the
    generated skin — and says nothing about it. `k9s info` prints the paths it
    resolved; both should be under `~/.config/k8s/k9s`.

### Why Neovim does not use the hex values

The palette has sixteen ANSI slots. Each colorscheme plugin ships far more
detail than that — treesitter captures, LSP semantic tokens, diagnostic
underlines. Re-deriving those from sixteen colours would be strictly worse,
so for Neovim the shared file only decides *which plugin* is in charge.

The exception is `matrix` and `amber-crt`, which no plugin implements:
mini.base16 builds their scheme from the palette file's hex values, and
diff colours are pinned to the palette's red and green afterwards.

All the plugins are installed; `lazy` is set from the active name, so
exactly one loads at startup and the rest sit on disk unloaded. That
is why switching needs a restart rather than a `:Lazy sync`.

### The prompt

starship, in the **bracketed-segments** style with **nerd-font-symbols**
icons:

```text
{dir} .config [{branch} main] [●●●] [↑14 ↓4] [{go} v1.26.1] [{clock} 3s]
❯
```

Status is read by **colour, not syntax** — green staged, yellow modified,
grey untracked, red deleted or conflicted, cyan divergence. Nothing to
decode. (Icons appear as `{name}` tags here for the same reason they are
escapes in the config: PUA codepoints do not survive being written into a
document.)

Two properties are load-bearing here:
Two properties are load-bearing here:

- **No backgrounds anywhere.** Every style is foreground-only. A styled
  background is an opaque terminal cell, so a powerline-style prompt
  paints a solid strip straight through Ghostty's blur. The generator
  asserts on any `bg:` and refuses to build, so this cannot regress by
  accident.
- **`starship.toml` is generated**, by `scripts/gen-starship.py`. Every
  icon is a Private Use Area codepoint, and PUA characters get silently
  dropped or substituted by editors, clipboards and diff tooling — a
  missing icon leaves no trace in a review. The generator emits them as
  `\uXXXX` escapes, so the file is pure ASCII and what you read is what
  starship gets. Regenerate rather than hand-editing.

!!! warning "Two TOML traps this cost real time to find"
    Escapes only work in TOML **basic** (double-quoted) strings. In a
    literal `'single-quoted'` string, `` is seven raw characters,
    and starship rejects it with `expected escaped_char`. Separately,
    starship needs `\[` for a literal bracket, and a basic string needs
    its backslash doubled — so the file must contain `\\[`.

    And a bare TOML key binds to the most recent `[table]`: a `palette`
    line at the *bottom* of the file silently becomes
    `memory_usage.palette`. It lives in the header for that reason.

It costs ~17ms per prompt inside a git repo and ~5ms outside one, plus
~5ms of `starship init` per shell. `zsh/prompt.zsh`, the hand-rolled
pure-zsh prompt it replaced, does the same job in ~9ms and is kept
working as the fast fallback — `.zshrc` has a commented line to switch
back.

`starship timings` attributes ~11ms of that to `git_status` and
`git_branch`. The toolchain chips are under 1ms each, so trimming them
buys nothing — git state is simply what a prompt like this costs.

### Why tmux is not wired in

Deliberately. The status line is two greys — `colour243` and `colour252` —
on `bg=default`, and that is worth keeping:

1. They are palette **indices**, not hex, so they already follow whatever
   theme the terminal is on, for free.
2. `bg=default` means the status line inherits the terminal background
   instead of painting its own, which is what keeps the blur visible
   behind it.

Adding per-theme colours to `tmux.conf` would break both.

## Adding a theme

1. Copy a palette: `cp theme/palettes/tokyonight.sh theme/palettes/mine.sh`
   — or start from a Ghostty built-in you liked under `theme try`: its
   file is in `/Applications/Ghostty.app/Contents/Resources/ghostty/themes/`.
2. Fill in the `THEME_*` values. `THEME_BAT` must name a theme `bat
   --list-themes` actually knows (`ansi` always works);
   `THEME_NVIM`/`THEME_LUALINE` are informational here. Check the bright
   black and selection colours: they are where bundled themes go wrong.
3. Add the matching entry to `nvim/lua/config/theme.lua`'s `M.themes`.
   Point it at an existing plugin (`plugin = "cyberdream"`, `"base16"`…)
   or add a spec in `nvim/lua/plugins/ui.lua`.
4. `python3 scripts/gen-starship.py` — the prompt palette is derived from
   the bright ANSI slots; set `THEME_PROMPT_<COLOUR>` in the palette file
   where those are pastels.
5. `theme mine`

Step 3 matters: an unknown name in `theme/current` falls back to
`tokyonight` in Neovim rather than throwing at startup, so a half-added
theme shows up as "the colorscheme didn't change", not as an error.

## Gotchas found while building this

Recorded because each one cost real time:

- **Ghostty's bundled `Solarized Osaka Night` is a byte-for-byte copy of
  `TokyoNight Night`.** A broken entry in their theme pack. The real
  palette here is converted from the upstream plugin's own HSL
  definitions, which is why `solarized-osaka.sh` has hex values rather
  than a `theme =` line.
- **`BAT_THEME=tokyonight_night` was silently doing nothing.** `bat` ships
  Catppuccin and Solarized but not Tokyo Night, so it fell back to its
  default. `theme` now fetches the `.tmTheme` and runs `bat cache
  --build`. Same for `delta`'s `syntax-theme`, which shares bat's
  registry.
- **A relative `[include] path` in `git/gitconfig` is silently skipped.**
  Git opens the file through the `~/.gitconfig` symlink without resolving
  it, so a relative path looks for `~/theme.gitconfig`. The include uses
  an absolute path for this reason.
- **The colorscheme is `solarized-osaka`, not `solarized-osaka-night`.**
  Unlike tokyonight, that fork's dark variant is the unsuffixed default.
- **Ghostty sets `TERM=xterm-ghostty`**, which matches neither `*256col*`
  nor `alacritty` in tmux's `terminal-overrides`. Without naming it, every
  colour inside tmux quietly drops to 256 — most visible as banding in
  Neovim. `tmux.conf` now lists it.

# Theming

One command recolours everything — Ghostty, Neovim, the prompt, fzf, `bat`,
`delta` and k9s — so the terminal and the editor always match.

!!! tip "Forgot the commands?"
    Type **`theme pick`** and choose from the list. For everything else, type
    **`theme commands`**: it prints the cheat sheet in the terminal.

## Switching theme

1. **`theme pick`** — a searchable list of every theme. The right-hand pane
   previews each one in its real colours as you move: swatches, a prompt, a
   diff. Press ++enter++ to switch, ++esc++ to cancel.
2. **Ghostty reloads by itself.** (If it ever doesn't — an older Ghostty,
   or `THEME_NO_RELOAD=1` set — press ++cmd+shift+comma++.)
3. **Restart Neovim** if it is open.

The shell you ran it in restarts itself. Other open shells pick up the new
colours with `exec zsh`.

Know the name already? `theme matrix` switches straight to it.

## Commands

| Command | What it does |
| --- | --- |
| **`theme pick`** | **choose a theme from a list with a live preview** |
| `theme <name>` | switch everything to a theme, e.g. `theme synthwave` |
| `theme <name> <tool>…` | switch only those tools, e.g. `theme matrix nvim` — [see below](#switching-only-some-tools) |
| `theme reset [tool]` | put one tool, or all of them, back on the shared theme |
| `theme next` | cycle to the next theme |
| `theme` | show which theme is active, and any tool on its own theme |
| `theme list` | every theme with a one-line description |
| `theme show [name]` | colour swatches for a theme, without switching |
| `theme find [word]` | search Ghostty's ~800 built-ins by name, with colour swatches |
| `theme try` | browse all ~800 of Ghostty's built-in themes with a live preview |
| `theme try "Name"` | preview one built-in in Ghostty and the prompt only |
| `theme add "Name"` | make a Ghostty built-in a full theme, Neovim included |
| `theme remove <name>` | delete a theme that `theme add` created |
| ++space++ ++u++ ++shift+c++ in Neovim | pick any installed Neovim colorscheme, this session only |
| `theme regen` | end a `try` preview, or repair the generated configs |
| `theme commands` | the cheat sheet, in the terminal (`theme-commands` works too) |

## Switching only some tools

Name the tools after the theme, and only those change:

```console
$ theme matrix nvim               # Neovim → matrix, everything else stays
$ theme synthwave ghostty         # just the terminal
$ theme oxocarbon ghostty nvim    # any combination
$ theme pick nvim                 # the picker, for one tool
$ theme                           # shows the overrides
matrix
  ghostty   → oxocarbon
  nvim      → oxocarbon
$ theme reset nvim                # Neovim back on the shared theme
$ theme reset                     # every tool back
```

A plain `theme <name>` switches everything and clears every override.

| Tool | What it covers |
| --- | --- |
| `ghostty` | the terminal: background, text and its 16 colours |
| `alacritty` | the fallback terminal |
| `prompt` | the starship prompt |
| `shell` | fzf, bat, the grey autosuggestions |
| `nvim` | the Neovim colorscheme and statusline |
| `git` | `git diff` colours (delta) |
| `k9s` | the Kubernetes TUI |
| `tmux` | the status line, pane borders, messages and copy-mode highlight |
| `herdr` | the agent workspace manager: sidebar, tabs, borders, accents |

`theme matrix tmux` changes tmux's **colours**. To change its **layout** —
what the status line shows: CPU, RAM, git, k8s and so on — use
`tmux theme pick`: see [tmux status line styles](tmux.md#status-line-styles).
Any layout works with any theme.

Each override is a file, `theme/current.<tool>`, next to `theme/current`.

## The themes

**Neon / hacker**

| Theme | Looks like |
| --- | --- |
| `matrix` | phosphor green on black, with red and yellow kept for errors and changes |
| `cyberpunk-icy` | neon magenta, cyan and mint on void black |
| `cyberdyne` | terminal green on deep cobalt |
| `blue-matrix` | electric blue and neon green on graphite |
| `synthwave` | neon pink, mint and gold on purple dusk |
| `outrun-electric` | hot pink and electric blue on midnight indigo |
| `oxocarbon` | IBM Carbon greys with cyan, blue and pink |
| `poimandres` | mint, ice blue and pink on cool slate |
| `amber-crt` | amber phosphor — for the look only: diffs and git status lose red/green |

**Everyday**

| Theme | Looks like |
| --- | --- |
| `tokyonight` | cool blue-violet on near-black (the default) |
| `catppuccin-mocha` | warm, soft, low-contrast |
| `gruvbox` | warm retro amber and olive on charcoal |
| `solarized-osaka` | deep teal-black with Solarized accents |

## More themes: Ghostty's ~800, and Neovim-only

The list above is the set that is tuned by hand. Beyond it, pick how much
should change:

| You want | Run | What changes |
| --- | --- | --- |
| to search by name | `theme find kanagawa` | nothing — lists matches with swatches |
| to browse everything Ghostty ships | `theme try` | nothing — opens Ghostty's own browser |
| to see one for a while | `theme try "Outrun Electric"` | **Ghostty + prompt only**; `theme regen` goes back |
| to keep one, everywhere | `theme add "Dracula"`, then `theme dracula` | **everything**, Neovim included |
| to get rid of one you added | `theme remove dracula` | |
| a different scheme in the editor only | ++space++ ++u++ ++shift+c++ in Neovim | **this Neovim session only** |

### `try` vs `add`: what changes

| | `theme try "Name"` | `theme add "Name"`, then `theme <name>` |
| --- | --- | --- |
| Ghostty | ✅ | ✅ |
| prompt | ✅ follows Ghostty's colours | ✅ |
| Neovim | ❌ stays on your theme | ✅ after a restart |
| fzf, bat, git diff, k9s | ❌ | ✅ |
| undo | `theme regen` | `theme <other>`, or `theme remove <name>` |

`try` only tells Ghostty "use your built-in X", which it can do for any of
its ~800 instantly. Neovim and the rest need a colours file, which is what
`add` makes. An added theme also works per tool: `theme add "Dracula"`, then
`theme dracula nvim`.

### Where to look

| | How | Good for |
| --- | --- | --- |
| **Best preview** | `theme try` | Ghostty's full-screen browser: every theme, live, in your own terminal with your font. Press ++question++ inside for its keys. |
| **Quick search** | `theme find <word>` | a name you half remember. Prints each match with swatches — its background and text ("Aa"), then red, green, yellow, blue, magenta, cyan — and marks ones you have already added. `theme find` alone lists all of them. |
| **On your own prompt** | `theme try "Name"` | how a theme looks on your real prompt, `ls` and `git status` before you commit to it. |
| **On the web** | [iterm2colorschemes.com](https://iterm2colorschemes.com) | browsing screenshots away from the terminal. Ghostty's themes come from this project; a few names differ slightly, so confirm with `theme find`. |

A typical session:

```console
$ theme find kanagawa            # what is there?
$ theme try                      # or browse everything in Ghostty's browser
$ theme try "Kanagawa Wave"      # see it on your own prompt
$ theme add "Kanagawa Wave"      # keep it -> becomes `kanagawa-wave`
$ theme kanagawa-wave            # switch, Neovim included
```

**`theme add`** converts the Ghostty theme into `theme/palettes/<name>.sh`.
Neovim builds its colorscheme from that same file (mini.base16), so the
editor uses exactly Ghostty's colours. It also repairs what bundled themes
most often get wrong — a grey too close to the text or background, a
selection too bright to read through — and notes the repair at the top of
the file. It warns when a theme's red and green are the same colour, since
diffs then lose their meaning. The name is the Ghostty name in lowercase
with dashes; give a second argument to choose your own:
`theme add "Builtin Dark" dark`.

**`theme try`** changes only Ghostty and the prompt; Neovim, bat and k9s
stay on your current theme, and `theme` shows "(Ghostty previewing: …)"
until you end it with `theme regen` or switch.

**The Neovim picker** lists every colorscheme installed (about 50: the
theme plugins' variants plus Neovim's own). It changes only the Neovim you
are in, until you restart it.

??? info "How the preview prompt follows Ghostty"
    The prompt switches to an `ansi` palette that names terminal colour
    slots ("bright-blue") instead of hex values, so it takes whatever
    colours Ghostty is showing.

??? info "Which Neovim colorscheme each theme uses"
    | Theme | Neovim | Note |
    | --- | --- | --- |
    | `tokyonight`, `catppuccin-mocha`, `gruvbox`, `solarized-osaka` | each theme's own plugin | |
    | `cyberpunk-icy`, `cyberdyne`, `blue-matrix` | cyberdream.nvim | one neon scheme shared by three terminal themes, so the editor looks the same across them |
    | `synthwave`, `outrun-electric` | fluoromachine.nvim | its `fluoromachine` and `retrowave` variants; `glow` off, as it paints backgrounds |
    | `oxocarbon` | oxocarbon.nvim | no transparency option; `theme.clear_background()` does it |
    | `poimandres` | poimandres.nvim | |
    | `matrix`, `amber-crt` | mini.base16 | built from the palette file itself, so the editor matches Ghostty exactly |

    The neon themes use `bat`'s `ansi` theme, which draws with the
    terminal's own colours.

??? info "Fixes to Ghostty's bundled versions"
    Several of the bundled themes these started from were broken, and are
    fixed in the palette files, each of which says why: Oxocarbon's ANSI
    slots are scrambled (its red is cyan), Synthwave Everything sets black
    and bright black to white, Poimandres' bright black equals its
    foreground, and the stock Matrix foreground is too dim to read.
    `matrix` is hand-tuned so red, yellow and teal still carry meaning.

## The look

The thing that makes this feel like glass is not the colour scheme — it is
**blur plus padding plus transparency all the way down the stack**. Any one
of them alone looks unfinished.

- `background-opacity = 0.86` with `background-blur = 20` in
  `ghostty/config` (`macos-glass-regular` via `local.conf` on macOS 26+)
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

### How tmux gets its colours

`theme` writes `tmux/theme.conf` (generated, gitignored): one tmux user
option per colour **role**, with the palette's hex value —
`@thm_fg`, `@thm_muted` (the palette's grey), `@thm_dim`, `@thm_border`,
`@thm_accent`, and `@thm_red` … `@thm_white`. The named colours (blue, cyan,
red…) are the **prompt's**, read from `starship.toml`'s `[palettes.<theme>]`,
so a blue chip on the status line is the same blue as the path in the prompt.
The styles use **one** blue, `@thm_blue`, and no cyan: in several themes
(oxocarbon, tokyonight) cyan is a second, brighter blue, and two blues
side by side read as a mismatch rather than as two colours.
The prompt uses the palette's bright slots (and hand-tuned values for some
themes: oxocarbon's plain "yellow" slot is teal). The styles never name a colour;
they say `#[fg=#{@thm_muted}]`, and tmux expands that every time it draws.
So sourcing a new `theme.conf` into the running server, which `theme` does
on every switch, recolours whichever style is active, including the
red, yellow and green warnings `tmux/bin/stat` prints.

Two things stay as before:

- Backgrounds are `default` everywhere, so the status line inherits the
  terminal background and Ghostty's blur stays visible.
- If `theme.conf` is missing, `styles/_base.conf` falls back to the old
  xterm greys (`colour243`, `colour252`) and ANSI names. `theme regen`
  writes it again.

Before this, tmux used the xterm 256-colour greys. Those are fixed values
that ignored the theme, which is why the status line looked the same grey
on every theme.

### How herdr gets its colours

herdr has a dozen built-in themes but no `include`, so `theme` rewrites the
`[theme]` and `[theme.custom]` tables **inside** `herdr/config.toml` and
leaves every other setting in that file alone. It uses herdr's `terminal`
base theme with all 19 colour tokens set from the palette, with the same
prompt colours tmux uses. `accent`, which colours the active tab and
highlights, is the theme's signature colour (the prompt's git-branch
colour), not its blue: most themes' blues are nearly the same periwinkle,
so a blue accent hardly changed between themes. `panel_bg` and
`sidebar_bg` are `reset`, so Ghostty's blur shows through. The result is
checked with `herdr config check` before it's written, and a running herdr
picks it up through `herdr server reload-config`.

`herdr/config.toml` is tracked, so a theme switch shows up there as a diff,
the same way `theme/current` does.

## Adding a theme

**From one of Ghostty's themes:** `theme add "<Ghostty name>"` does all of
the below for you — see [More themes](#more-themes-ghosttys-800-and-neovim-only).

**By hand:**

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

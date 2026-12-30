# dotfiles

My `~/.config`. One repo for every machine: macOS, Linux desktops,
headless Linux servers and (optionally) Windows.

Neovim is the centrepiece, tuned for reading unfamiliar code and with Claude
wired in. Around it are zsh, tmux, Ghostty and one colour palette shared by
every tool.

> **Full docs:** run `make serve` and open <http://127.0.0.1:8000>, or browse
> [`docs/`](docs/index.md) here on GitHub. This README is the short version.

## The stack

| Layer | Choice | Notes |
| --- | --- | --- |
| Editor | Neovim ≥ 0.12 | lazy.nvim, native LSP, fzf-lua, blink.cmp, conform, Claude Code + CodeCompanion + Copilot |
| Shell | zsh, no framework | starship prompt, fzf, fzf-tab, zoxide, eza, autosuggestions |
| Multiplexer | tmux | prefix `Ctrl-a`, auto-attaches over SSH |
| Terminal | Ghostty (Alacritty fallback) | a Nerd Font (`font pick`), blur/glass |
| Git | git + delta + lazygit + gh / gh-dash | PR review inside Neovim (diffview, octo) |
| Containers | docker / kubectl aliases, lazydocker, k9s | configs pulled back into `~/.config` |
| Theme | `tokyonight` · `gruvbox` · `matrix` · `synthwave` · … (`theme list`) | `theme pick` or `theme <name>` switches every tool at once |

## Tools

Everything `make tools` installs, and what each one is for. The install list
itself lives in [`bootstrap`](bootstrap) (`BREW_FORMULAE`, `BREW_CASKS`).
`make docs` fails if a tool there is missing from this table.

| Group | Tool | What it does here |
| --- | --- | --- |
| **Editor** | `neovim` | the editor; config in `nvim/` |
| | `tree-sitter-cli` | builds the syntax parsers nvim-treesitter uses |
| | `ripgrep` · `fd` | grep and file finding, used by the Neovim pickers and the shell |
| | `node` | runtime for Mason's language servers (vtsls, basedpyright, prettier) and Copilot |
| | `shellcheck` | shell linting, in Neovim and on `scripts/` |
| **Shell** | `starship` | prompt, coloured from the active theme |
| | `fzf` | fuzzy finder: `Ctrl-r` history, `Ctrl-t` files, fzf-tab completion |
| | `zoxide` | `z <dir>` jumps to frequent directories |
| | `eza` · `bat` | `ls` and `cat` replacements with icons, git status and syntax highlighting |
| | `zsh-autosuggestions` · `zsh-syntax-highlighting` | fish-style suggestions and command colouring |
| | `tlrc` | `tldr <cmd>`: short, example-first man pages |
| **Terminal** | `ghostty` | the daily terminal (macOS cask) |
| | `alacritty` | fallback terminal |
| | `font-jetbrains-mono-nerd-font` | the default font, with the icons everything uses; `font pick` switches |
| | `tmux` | multiplexer, prefix `Ctrl-a`, auto-attaches over SSH |
| | `herdr` | workspace manager for AI coding agents, prefix `Ctrl-b`; config in `herdr/` |
| **Git** | `delta` | side-by-side, syntax-highlighted diffs for `git diff`/`log` |
| | `lazygit` | git TUI, also `Space g g` in Neovim |
| | `gh` | GitHub CLI; also runs the gh-dash PR dashboard extension |
| **Containers** | `lazydocker` | Docker TUI |
| | `k9s` | Kubernetes TUI |
| **VMs** | `lima` | Linux VMs from the YAML in `lima/`; `vm new kali` (macOS only, see [docs/vms.md](docs/vms.md)) |
| **Runtimes** | `mise` | per-project node / python / go versions from `mise.toml` |
| **System** | `btop` | process and resource monitor |
| | `mtr` | traceroute and ping combined |
| | `ncdu` | find what's eating disk space |
| | `watch` | re-run a command every few seconds |
| | `jq` | JSON on the command line |

Not from Homebrew, so `make verify` prints their versions for comparing
machines: **Claude Code** (`claude`, native installer) and **mkdocs-material**
(docs site). Inside Neovim, **Mason** installs the language servers and
formatters. Run `:Mason` to see them.

## Quick start

This repo **is** `~/.config`, so clone it there. `make install` links the few
files that live outside `~/.config` and **reports** missing tools without
installing them.

```bash
# macOS and Linux: Homebrew is the package manager on both
# (Linux needs build tools + zsh first, see docs/setup.md)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

git clone https://github.com/codephilip/dotfiles.git ~/.config
cd ~/.config
make tools | sh    # install the tool list from bootstrap
make verify        # dry run: what would be linked, what's missing
make install       # link ~/.zshrc ~/.tmux.conf ~/.gitconfig (~/.ssh/config), generate theme files
exec zsh
nvim               # plugins install themselves; :Mason for language servers
```

**Windows:** `make windows` from Git Bash with scoop. See
[docs/windows.md](docs/windows.md).

After that, do the one-time logins a public repo can't hold: restore
`ssh/config`, `gh auth login`, `gh extension install dlvhdr/gh-dash`, install
Claude Code, `:Copilot auth` in Neovim, and put secrets in `~/.zshrc.local`.
On a Mac, also fix key repeat. **[docs/setup.md](docs/setup.md)** has all of
it: how the repo is laid out on disk, the per-distro Linux steps, the
[first-run list](docs/setup.md#first-run), a checklist to confirm it worked,
adopting an existing `~/.config`, and keeping machines in sync.

## Everyday commands

```bash
make help            # every make target
make verify          # health report for this machine; changes nothing
make install         # re-run after a git pull (idempotent)

tmux theme pick      # tmux status line styles: CPU, RAM, user@host, k8s, AWS…, live preview
                     #   (tmux theme commands for the rest; C-a S inside tmux)

git-commands         # keys and aliases, read live from the config. Also:
                     #   kube- tmux- nvim- herdr- lima-commands (--full: the long notes)
                     #   starship- font-commands list the prompt styles and fonts
                     #   fzf- rg-commands    find by name, search inside files
                     #   zsh- vim- docker- theme-commands print a bat cheatsheet
```

### Virtual machines

```bash
vm new kali                 # create and start a Linux VM (or: vm new ubuntu)
vm sh kali                  # open a shell in it
vm list                     # every VM; vm stop / start / delete -f NAME
lima-commands               # the full cheat sheet
```

### Fonts and prompt styles

```bash
font pick                   # choose from a list, previewed live  ← start here
font                        # list the fonts (also: font-commands)
font now                    # just the font and size in use
font fira-code              # switch Ghostty and Alacritty, installing it if needed
font size 15                # change the size
font install                # new machine: download every font in the list

prompt                      # list the prompt styles (also: starship-commands)
prompt pure-preset          # switch to one of starship's presets
prompt reset                # back to our own prompt
```

### Themes

One command recolours Ghostty, Neovim, the prompt, fzf, bat, delta and k9s.
Ghostty reloads by itself; restart Neovim to pick up a switch.

```bash
theme pick                  # choose from a list with a live preview  ← start here
theme <name>                # switch directly, e.g. theme matrix
theme next                  # cycle to the next theme
theme list                  # every theme, active one marked
theme commands              # the full cheat sheet

theme matrix nvim           # switch ONLY some tools: ghostty alacritty prompt
theme synthwave tmux        #   shell nvim git k9s tmux
theme reset                 # put every tool back on the shared theme
```

**More themes.** There are three ways to go beyond the built-in list,
depending on how much you want to change:

| Want | Command | Changes |
| --- | --- | --- |
| search Ghostty's ~800 themes by name | `theme find kanagawa` | nothing — lists matches with colour swatches |
| look through them with a live preview | `theme try` | nothing — opens Ghostty's browser |
| try one of them for now | `theme try "Outrun Electric"` | Ghostty + prompt only; `theme regen` undoes it |
| keep one, everywhere | `theme add "Dracula"` then `theme dracula` | everything, Neovim included (built from the same colours) |
| keep one, for some tools | `theme add "Dracula"` then `theme dracula nvim` | only the tools you name |
| drop one you added | `theme remove dracula` | |
| a different Neovim scheme, editor only | `Space u C` inside Neovim | this Neovim session only |

**Where to look:** `theme try` is the best preview — every theme, full screen,
in your real terminal. `theme find <word>` is the quick search when you half
remember a name. Online, the same themes are in the gallery at
[iterm2colorschemes.com](https://iterm2colorschemes.com) (Ghostty's set comes
from that project).

See [docs/theming.md](docs/theming.md) for the full list and how it works.

Inside Neovim: press `Space` and wait, and which-key lists everything.
`:Doctor` checks the setup's health.

## Layout

```text
~/.config/
├── bootstrap             symlinks + tool report  (make install / verify / tools)
├── Makefile              entry point for everything
├── nvim/                 Neovim: init.lua, lua/config, lua/plugins, lazy-lock.json
├── zsh/                  .zshrc (→ ~/.zshrc), vendored fzf-tab
├── tmux/tmux.conf        → ~/.tmux.conf
├── git/                  gitconfig (→ ~/.gitconfig), global ignore, aliases
├── ghostty/  alacritty/  terminals
├── starship.toml         prompt (generated from the palette by scripts/gen-starship.py)
├── theme/                palettes (source of truth) + the active theme name
├── docker/  k8s/         aliases, lazydocker and k9s configs
├── gh/  gh-dash/         GitHub CLI and PR dashboard
├── herdr/config.toml     herdr, the agent workspace manager
├── lima/                 Linux VM recipes, run with vm
├── htop/                 process monitor layout
├── scripts/              theme, font, vm, show-servers, newscript, windows-setup, gen-starship.py, *-commands
├── command-cheatsheets/  long-form terminal references (--full)
└── docs/  mkdocs.yml     the docs site
```

Some files are **generated and gitignored**: `ghostty/theme.conf`,
`alacritty/theme-current.toml`, `git/theme.gitconfig`,
`starship-current.toml` and the k9s skin. `make install` creates them. Don't
edit them by hand.

**Not tracked, on purpose:** `ssh/`, `~/.zshrc.local`, `ghostty/local.conf`,
and the state other tools write into `~/.config` (gh tokens, stripe keys,
caches). [`.gitignore`](.gitignore) is an **allowlist**: everything at the
top level is ignored except the directories it names, so a new tool's
directory is invisible to git until you add it.

## Docs

The long-form docs are a [MkDocs Material](https://squidfunk.github.io/mkdocs-material/)
site in `docs/`:

```bash
brew install mkdocs-material   # once (or: pip install mkdocs-material)
make serve                     # live reload at http://127.0.0.1:8000
make docs                      # strict build into ./site; fails on dead links
```

| Page | What's there |
| --- | --- |
| [Setup](docs/setup.md) | how it works, new machine on macOS / Linux / Windows, first-run logins, syncing machines |
| [Neovim](docs/neovim/index.md) | architecture, every plugin, key bindings, PR review, CI, AI workflow |
| [Shell](docs/shell/index.md) | zsh, prompt, fzf bindings, aliases and functions |
| [tmux](docs/tmux.md) | every key, stock and ours |
| [Docker and Kubernetes](docs/containers.md) | aliases, lazydocker, k9s |
| [Virtual machines](docs/vms.md) | Lima VMs with `vm`, memory sizing, UTM desktops |
| [Terminal](docs/terminal.md) | Ghostty, Alacritty, fonts |
| [Theming](docs/theming.md) | how one palette reaches every tool, adding a theme |
| [Git](docs/git.md) | config, aliases, delta |
| [Windows](docs/windows.md) | scoop + MSYS2 setup |
| [Troubleshooting](docs/troubleshooting.md) | failures that actually happened, and their fixes |
| [Maintenance](docs/maintenance.md) | rules, checklists and the monthly routine that keep this repo accurate |

## Keeping it maintained

The short version of [docs/maintenance.md](docs/maintenance.md):

- **One source of truth per fact.** The tool list is in `bootstrap`, colours
  are in `theme/palettes/`, plugin versions are in `nvim/lazy-lock.json`.
  Docs link to these and don't copy them.
- **Machine-specific settings go in local files** (`~/.zshrc.local`,
  `ghostty/local.conf`), not in hostname checks.
- **`.gitignore` is an allowlist.** Nothing at the top of `~/.config` is
  tracked unless `.gitignore` names it with `!/<dir>/`, so a new tool's
  state never shows up by accident. Track a new config on purpose.
- **Private lines get `# local-only`.** In `gh-dash/config.yml`, a line
  ending in `# local-only` stays on this machine and is never committed.
- **Monthly:** `brew upgrade`, run the
  [Neovim routine](nvim/README.md#maintenance), `make verify`, `make docs`.
  Commit, then on each other machine run
  `git pull && make install && nvim "+Lazy restore"`.

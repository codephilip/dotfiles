# Dotfiles

Working reference for the setup in `~/.config`. Everything here describes what is
actually installed and configured, not what could be.

## The stack

| Layer | Choice | Why |
|---|---|---|
| Editor | Neovim ≥ 0.12 | 44 plugins, tuned for reading unfamiliar code |
| Shell | zsh | starship prompt, fzf, zoxide, autosuggestions |
| Terminal | Ghostty (Alacritty as fallback) | macOS 26 glass material, splits and tabs |
| Multiplexer | tmux | auto-attaches over SSH |
| Theming | one palette, many themes incl. a neon/hacker set | [`theme pick`](theming.md) switches every tool at once |
| AI | Claude Code + CodeCompanion | diff-reviewed edits inside the editor |

## Setting this up on a new machine

[Setup](setup.md) has the full sequence for macOS, Linux (desktop or headless
server) and Windows. In short: install Homebrew (on Linux too), clone to
`~/.config`, run `make tools | sh`, run `make install`, then open `nvim` and
let lazy.nvim bootstrap. The same steps are in the
[README](https://github.com/codephilip/dotfiles#quick-start), which you can
read before `mkdocs-material` is installed.

Keeping several machines consistent, and keeping these docs accurate, is
covered on [Maintenance](maintenance.md).

## Layout

```text
~/.config/
├── nvim/              Neovim config — see the Neovim section
├── zsh/.zshrc         symlinked from ~/.zshrc
├── zsh/plugins/       vendored fzf-tab, so a clone needs nothing fetched
├── starship.toml      prompt (theme/ generates starship-current.toml)
├── git/gitconfig      symlinked from ~/.gitconfig
├── ghostty/           primary terminal
├── alacritty/         fallback terminal
├── tmux/              multiplexer
├── herdr/             agent workspace manager (config.toml only)
├── lima/              Linux VM recipes, run with `vm`
├── docker/  k8s/      aliases, lazydocker and k9s configs
├── htop/              process monitor layout
├── theme/             palettes + active theme; scripts/theme generates from these
├── scripts/           theme, font, vm, show-servers, *-commands cheat sheets
├── bootstrap          symlinks + tool report; run via `make install`
├── command-cheatsheets/   long-form references (`<tool>-commands --full`)
└── docs/              this site
```

Generated files (`ghostty/theme.conf`, `alacritty/theme-current.toml`,
`git/theme.gitconfig`, `starship-current.toml`) are gitignored and absent from a
fresh clone — `make install` writes them. Never hand-edit them; see
[Theming](theming.md).

## Start here

<div class="grid cards" markdown>

-   __Neovim__

    ---

    The centrepiece. Architecture, every plugin and what it does, the bindings
    worth memorising, and the Claude review loop.

    [:octicons-arrow-right-24: Neovim](neovim/index.md)

-   __Shell__

    ---

    What `ll` now does, the fzf bindings you did not have before, and how the
    prompt is assembled.

    [:octicons-arrow-right-24: Shell](shell/index.md)

-   __tmux__

    ---

    Every key, stock prefix and all, plus the two things this config changes.

    [:octicons-arrow-right-24: tmux](tmux.md)

-   __Docker and Kubernetes__

    ---

    The `docker`, `kubectl` and k9s shortcuts, and which cleanup command
    deletes your volumes.

    [:octicons-arrow-right-24: Docker and Kubernetes](containers.md)

-   __Virtual machines__

    ---

    Kali and Ubuntu on a Mac with one `vm` command, and how much memory to give
    them.

    [:octicons-arrow-right-24: Virtual machines](vms.md)

-   __Terminal__

    ---

    Fonts, themes, and the one setting that controls whether icons render at all.

    [:octicons-arrow-right-24: Terminal](terminal.md)

-   __Troubleshooting__

    ---

    The failure modes that have actually happened here, with the fix for each.

    [:octicons-arrow-right-24: Troubleshooting](troubleshooting.md)

</div>

## Conventions

Keys are written as they are pressed. The Neovim leader is ++space++, so
++space++ ++f++ ++f++ means *press space, then f, then f* — not a chord.

Every reference table is split into two tabs:

- **Ours**: what this repo adds or changes, such as aliases, functions,
  rebound keys and changed defaults. It only works on a machine with this
  config.
- **Stock**: what the tool does out of the box. It works everywhere: a server
  you SSH into, a colleague's laptop, a fresh install.

The tabs are linked, so picking **Stock** on one page switches every page to
it. That makes it a quick way to rehearse what you'd have on a box without
these dotfiles.

Commands you run in a shell are shown without a prompt character so they can be
copied directly:

```bash
nvim --headless "+Lazy! sync" +qa
```

## Rebuilding this site

```bash
cd ~/.config
make serve     # live-reload on http://127.0.0.1:8000
make docs      # build static site into ./site
```

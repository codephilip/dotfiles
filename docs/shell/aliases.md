# Aliases and functions

Every shortcut `.zshrc` defines, in one place. Tool-specific sets have their
own pages:

- **git**: `gs`, `gl`, `gco`… on the [Git](../git.md#commands) page
- **docker** and **kubectl**: `dps`, `kgp`, `ksh`… on the
  [Docker and Kubernetes](../containers.md) page
- **Lima**: every `vm` command on the
  [Virtual machines](../vms.md#commands) page

`alias` with no arguments lists everything defined in the current shell, and
`type <name>` tells you what a single one expands to.

Everything on this page is **ours**. The **Stock** tabs give what to type on
a machine without this config.

## Quick reference

=== "Ours"

    | Alias | Does |
    |---|---|
    | `ll` | Long listing with hidden files and git status |
    | `lt` | Tree, 2 levels |
    | `..` | Up one directory |
    | `z <partial>` | Jump to a frequently used directory |
    | `cdr` | Repo root |
    | `mkcd <dir>` | Make a directory and enter it |
    | `v <file>` | nvim |
    | `fv` | Fuzzy-find a file, open it in nvim |
    | `lg` / `ld` | lazygit / lazydocker |
    | `vm new kali` / `vm sh kali` | Create a Linux VM / open a shell in it |
    | `ports` | Listening TCP ports |
    | `killport <n>` | Kill whatever holds port `n` |
    | `zreload` | Restart the shell after editing `.zshrc` |

=== "Stock"

    | Command | Does |
    |---|---|
    | `ls -lah` | Long listing with hidden files |
    | `find . -maxdepth 2` | Rough tree, when `tree` isn't installed |
    | `cd ..` | Up one directory |
    | `cd -` | Previous directory |
    | `cd "$(git rev-parse --show-toplevel)"` | Repo root |
    | `mkdir -p dir && cd dir` | Make a directory and enter it |
    | `vi <file>` | Whatever `vi` the machine has |
    | `lsof -iTCP -sTCP:LISTEN -P` | Listening TCP ports |
    | `kill -9 $(lsof -ti tcp:8080)` | Kill whatever holds port 8080 |
    | `exec $SHELL` | Restart the shell |

## Files

`ls` and friends use [eza](https://github.com/eza-community/eza) when it is
installed, and fall back to plain `ls` flags when it is not.

| Alias | Does |
|---|---|
| `ls` | Icons, directories first |
| `ll` | Long listing: hidden files, git status column, relative dates |
| `la` | All files, no detail |
| `l` | One per line |
| `lt` / `ltt` | Tree, 2 / 3 levels deep |
| `llg` | Long listing that skips anything `.gitignore`d |

Without eza, `ls`, `ll`, `la` and `l` still exist as plain `ls` flags; the
tree and `llg` forms don't.

The `--git` column in `ll` and `llg` is explained in
[Shell](index.md#listing-files).

## TUIs

| Alias | Key | Opens |
|---|---|---|
| `lg` | ++ctrl+g++ | lazygit, for the repo you're in |
| `ld` | ++ctrl+o++ | lazydocker. See [Docker and Kubernetes](../containers.md#lazydocker) |
| `k9s` | | k9s, for the current kube context |

The keys work from any prompt without typing anything; see
[key bindings](keybindings.md#tuis).

`ld` hides the system linker when you type it, but only then. Aliases never
apply inside scripts, so compilers still find the real `ld`. Type `command ld`
if you ever need it by hand.

## Hidden files

Dotfiles (`.env`, `.github/`, `.zshrc`) are hidden by default in plain `ls`
and shown by the long forms:

| Command | Dotfiles |
|---|---|
| `ls`, `l`, `lt`, `ltt` | Hidden |
| `ll`, `la`, `llg` | Shown |
| `ls -a`, `lt -a` | Shown. `-a` works with any of them |
| `ls -A` | Shown, without `.` and `..` (with plain `ls`, not eza) |

`llg` also drops anything matched by `.gitignore`, so a gitignored `.env` stays
out of it even though it's a dotfile.

Other places dotfiles do or don't appear:

- **fzf** (++ctrl+t++, ++alt+c++, `fv`) includes them, but skips `.git` and
  gitignored files. That comes from `fd --hidden` in `FZF_DEFAULT_COMMAND`.
- **Globs** don't match them. `rm *` leaves `.env` alone, and `ls *.yml` misses
  `.pre-commit-config.yml`. Write the dot explicitly: `ls .*.yml`.
- **Tab completion** only offers them once you've typed the leading `.`.

## Moving around

| Command | Does |
|---|---|
| `..` / `...` / `....` | Up 1, 2, 3 directories |
| `nvim/` | A bare directory name changes into it (`AUTO_CD`) |
| `cd -` | Previous directory |
| `z <partial>` | Jump to a frequently used directory (zoxide) |
| `zi` | Pick from zoxide's list interactively |
| `cdr` | Repo root of the current git repository |
| `mkcd <dir>` | `mkdir -p`, then `cd` into it |
| `cl` | `clear` |

## Safety nets

`rm`, `cp` and `mv` are aliased to their `-i` forms, so each one asks before
deleting or overwriting a file. To skip the prompt for one command, call the
real binary: `command rm file` or `\rm file`.

Stock `rm` does **not** ask. On a server, `rm -i` is yours to remember.

## Editing

| Alias | Does |
|---|---|
| `v` / `vi` / `vim` | `nvim` |
| `fv` | Fuzzy-find a file with a preview, open it in nvim |
| `zshrc` | Open `~/.config/zsh/.zshrc` |
| `nvimrc` | Open `~/.config/nvim/init.lua` |
| `zreload` | `exec zsh`: restart the shell to apply `.zshrc` edits |

## System

| Command | Does |
|---|---|
| `ports` | List every listening TCP port and its process |
| `killport <n>` | `kill -9` whatever holds port `n` |
| `show-servers` | List the hosts in `~/.ssh/config` with address, user, port and key. `show-servers prod` filters, `--check` tests whether each one answers |
| `newscript <name>` | Create an executable script in `~/.config/scripts` and open it |
| `theme <name>` | Switch the [theme](../theming.md) everywhere, then restart the shell |
| `theme` / `theme list` | Show the active theme / list the available ones |
| `theme next` | Cycle to the next theme |
| `font pick` | Choose a font from a list, previewed live in the terminal |
| `font now` | Print the font and size in use |
| `font <name>` | Switch the font in Ghostty and Alacritty. `font` lists them, `font size 15` changes the size |
| `tmux theme pick` | Choose a [tmux status line style](../tmux.md), previewed live |
| `prompt <name>` | Switch the prompt to a starship preset. `prompt` lists them, `prompt reset` goes back to ours |

## Virtual machines

`vm` is a script around [Lima](../vms.md), for Linux VMs on a Mac.

| Command | Does |
|---|---|
| `vm recipes` | What can be created: `kali`, `ubuntu` |
| `vm new kali` | Create and start one |
| `vm sh kali` | Open a shell; add a command to run just that |
| `vm list` | Every VM and whether it's running |
| `vm start kali` / `vm stop kali` | Boot / shut down |
| `vm delete -f kali` | Delete it, keeping `~/vms/kali` |

## Cheatsheets

**Live sheets** are scripts in `~/.config/scripts/`. Each reads the tool's real
config when it runs, so it never goes stale, and all of them share one layout
and one key notation (`Ctrl+a c`, `Alt+j`, `Space ff`), drawn by
`scripts/cheatsheet-render`. Add `--full` for the long-form notes in
`command-cheatsheets/`.

| Command | Reads |
|---|---|
| `git-commands` | `git/aliases.sh` and the `git config` aliases, paired: `gco  g co  git checkout` |
| `kube-commands` | `k8s/aliases.sh`; the header shows the current context and namespace. `k8s-commands` is an alias |
| `tmux-commands` | `~/.tmux.conf`, loaded into a throwaway tmux server (your sessions are untouched) |
| `nvim-commands` | every keymap with a `desc`, from a headless nvim, grouped by the which-key groups |
| `herdr-commands` | herdr's defaults plus the `[keys]` overrides in `herdr/config.toml`, and what is still unbound |
| `lima-commands` | the `vm` commands, plus the recipes and VMs on this machine |
| `starship-commands` | the prompt styles `starship` ships, and which one is active. Plain `prompt` shows it too |
| `font-commands` | the fonts `font` can switch to, which are installed, and the one in use. Plain `font` shows it too |
| `fzf-commands` | fzf keys and search syntax, plus the functions in `zsh/.zshrc` that use fzf |
| `rg-commands` | searching inside files with ripgrep. Written by hand, reads no config |

A new alias needs no other change: a short comment after a blank line in an
aliases file (`# Get`) starts a section. A tmux binding shows its `-N` note, a
Neovim keymap its `desc`.

**Static sheets** print a file from `~/.config/command-cheatsheets/` through `bat`:

| Alias | Covers |
|---|---|
| `zsh-commands` | zsh line editing and shell tricks |
| `docker-commands` | docker aliases |
| `theme-commands` | theme switching: `theme pick`, `try`, the theme list |
| `vim-commands` | Standalone Vim guide, basic to advanced |

## Local additions

`~/.zshrc.local` is sourced last and is never committed. Put
machine-specific aliases and secrets there.

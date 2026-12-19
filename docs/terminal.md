# Terminal

Three emulators are installed. **Ghostty is the daily driver**
(`ghostty/config`); Alacritty is the portable fallback and the only one used on
[Windows](windows.md); Warp is still on
disk but no longer configured against.

Alacritty is styled to match Ghostty: the same palette, opacity, blur,
padding, font and cursor, so moving between them is not a visual jump.
Ghostty stays primary because it can use the macOS 26 **glass material**,
which keeps text legible over a busy wallpaper better than a plain blur,
and because it has splits, tabs and shell integration. See
[Theming](theming.md) for the full picture.

!!! danger "They do not share settings"
    Setting a font in `alacritty.toml` does nothing for Ghostty or Warp, and
    vice versa. This has already caused one round of missing icons.

!!! tip "Colours are not set per-emulator"
    Ghostty's and Alacritty's palettes are **generated** from
    `theme/palettes/<name>.sh` — do not edit colours in `ghostty/config`
    or `alacritty.toml`. Run `theme <name>` instead.

## Fonts

Every glyph in the Neovim statusline, file tree, completion menu and starship
prompt comes from a **Nerd Font** configured in the terminal emulator. Neovim
cannot supply it.

Installed: `JetBrainsMono Nerd Font` (via `brew install --cask font-jetbrains-mono-nerd-font`).

### Switching font

```zsh
font pick            # choose from a list with a live preview
font                 # list the fonts (same as font-commands)
font now             # just the font and size in use
font fira-code       # switch both terminals; offers to install it if missing
font size 15         # change the size
font install         # download every font in the list that is missing
font install hack    # or just the ones you name
font "PT Mono"       # any installed font, by its full name
```

`font pick` changes the font of the terminal itself as you move through the list,
because a preview pane cannot show a different font. ++enter++ keeps it, ++esc++
puts the old one back. It lists installed fonts only.

Ghostty and Alacritty both pick up the change straight away. (On Ghostty older
than 1.4, press ++cmd+shift+comma++.) Downloads come from
Homebrew. To offer another font, add a line to
`FONTS` in `scripts/font`. The command edits these lines, so a switch shows up in
`git diff`:

=== "Ghostty"

    `~/.config/ghostty/config`:

    ```ini
    font-family = JetBrainsMono Nerd Font
    font-size = 15
    adjust-cell-height = 8%
    font-thicken = true
    ```

    `adjust-cell-height` is the line-height knob — it adds leading without
    clipping descenders, which is what `[font.offset]` was approximating in
    Alacritty. `ghostty +list-fonts` shows what is actually available.

    After a hand edit, reload with ⌘⇧,.

=== "Warp"

    `~/.warp/settings.toml`:

    ```toml
    [appearance.text]
    font_name = "JetBrainsMono Nerd Font"
    font_size = 13.0
    line_height_ratio = 1.3
    ```

    Warp's default is `Hack`, which has **no** Nerd Font glyphs. Restart Warp
    after editing.

    If settings sync overwrites the file, set it in the UI instead:
    Settings → Appearance → Text → Terminal Font.

=== "Alacritty"

    `~/.config/alacritty/alacritty.toml`:

    ```toml
    [font.normal]
    family = "JetBrainsMono Nerd Font"
    style = "Regular"
    ```

### Verifying

If these render as boxes, the font is not active:

```text
     ⎈ 󱁢 
```

## Theme

Both terminals, the prompt, Neovim and the CLI tools take their colours from one
palette. `theme` shows the active one and `theme <name>` switches it; see
[Theming](theming.md).

## Key repeat

macOS defaults make `hjkl` feel sluggish. Three steps, and the **order
matters** — see [troubleshooting](troubleshooting.md#holding-j-or-k-crawls-one-line-at-a-time)
for the full account.

**1. System Settings → Keyboard.** *Key Repeat Rate* to the fastest notch,
*Delay Until Repeat* to the shortest.

**2. Then, in a terminal:**

```bash
defaults write -g KeyRepeat -int 1                      # ~15ms between repeats
defaults write -g InitialKeyRepeat -int 15              # ~225ms before repeat starts
defaults write -g ApplePressAndHoldEnabled -bool false  # no GUI equivalent
```

**3. Log out and back in.** macOS reads the rate at login, so a terminal
relaunch does nothing.

!!! info "Why the slider first, and the commands second"
    They are not alternatives — each does something the other cannot, and the
    GUI has to go first.

    `KeyRepeat 1` is faster than the slider can express (its floor is `2`), so
    the commands have to come *after* it. Go the other way round and the slider
    silently resets your `1` back to `2`. `ApplePressAndHoldEnabled` has no GUI
    control at all, and while it is on, holding a key opens the accent-character
    picker **instead of repeating** — no rate helps.

    In practice the writes also do not take unless the pane has set the sliders
    first, which is why step 1 is not optional.

!!! warning "Touching the slider again undoes step 2"
    Any later visit to Settings → Keyboard that nudges either slider resets
    `KeyRepeat` to `2`. Re-run the commands if you do.

Revert with:

```bash
defaults delete -g KeyRepeat
defaults delete -g InitialKeyRepeat
defaults delete -g ApplePressAndHoldEnabled
```

## Key bindings

Ghostty adds exactly one key binding, so muscle memory transfers to a vanilla
install. Alacritty adds the same one, plus the word and line jumps Ghostty has
by default. Ghostty's stock set is long and macOS-native; the ones worth
knowing are below. `ghostty +list-keybinds --default` prints all of them.

=== "Ours"

    | Keys / setting | Where | Does |
    |---|---|---|
    | ++shift+enter++ | Ghostty, Alacritty | Sends `ESC CR`: a newline in Claude Code and most REPLs instead of submitting |
    | Left ++option++ is ++alt++ | Ghostty, Alacritty | `macos-option-as-alt = left` / `option_as_alt = "OnlyLeft"`. Right ++option++ still types accented characters |
    | Copy on select | Ghostty, Alacritty | `copy-on-select = clipboard` / `save_to_clipboard`: selecting text copies it, no ++cmd+c++ needed |
    | Splits keep the directory | Ghostty | `window-inherit-working-directory`: new tabs and splits open where you were |

=== "Stock"

    Ghostty on macOS. Every one of these works on a fresh install.

    | Keys | Does |
    |---|---|
    | ++cmd+t++ / ++cmd+n++ | New tab / new window |
    | ++cmd+1++ … ++cmd+8++, ++cmd+9++ | Go to tab by number, last tab |
    | ++cmd+shift+bracket-left++ / ++cmd+shift+bracket-right++ | Previous / next tab (also ++ctrl+shift+tab++ / ++ctrl+tab++) |
    | ++cmd+d++ / ++cmd+shift+d++ | Split right / split down |
    | ++cmd+alt+left++ (any arrow) | Move to the split in that direction |
    | ++cmd+bracket-left++ / ++cmd+bracket-right++ | Previous / next split |
    | ++cmd+ctrl+left++ (any arrow) | Resize the split |
    | ++cmd+ctrl+equal++ | Equalize splits |
    | ++cmd+shift+enter++ | Zoom the split (toggle) |
    | ++cmd+w++ | Close the split or tab |
    | ++cmd+plus++ / ++cmd+minus++ / ++cmd+0++ | Font bigger / smaller / reset |
    | ++cmd+f++, ++cmd+g++ / ++cmd+shift+g++ | Search, next / previous match |
    | ++cmd+up++ / ++cmd+down++ | Jump to the previous / next shell prompt |
    | ++cmd+k++ | Clear the screen |
    | ++cmd+shift+p++ | Command palette |
    | ++cmd+comma++ / ++cmd+shift+comma++ | Open config / **reload config**. Ghostty has no CLI reload |
    | ++cmd+enter++ | Fullscreen |

    ++alt+left++ / ++alt+right++ move by word, and ++cmd+left++ /
    ++cmd+right++ jump to the start / end of the line. `alacritty.toml` binds
    the same keys, plus ++cmd+backspace++ to delete to the start of the line.

Ghostty splits and tmux panes overlap. Use tmux on anything you might SSH
into or want to detach from; Ghostty splits are fine for a quick side-by-side
on this machine.

## tmux

Auto-attaches on SSH only; local shells are left alone. The prefix is
++ctrl+a++ rather than ++ctrl+b++, and every key after it is stock. The full
reference, ours and stock, is on the [tmux](tmux.md) page.

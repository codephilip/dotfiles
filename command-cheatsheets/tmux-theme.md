# tmux theme — Status Line Styles

Switch what the tmux status line shows and how it looks. Colours come
from the terminal, so every style matches whatever `theme` is active.

## Start here

```
tmux theme pick          choose from a list — the status line previews
                         each style LIVE as you move; Enter keeps, Esc reverts
prefix S                 the same picker, in a popup, from inside tmux
tmux theme               which style is active
tmux theme commands      this sheet
```

## Switching

```
tmux theme dev           switch to a style (applies at once, every session)
tmux theme next          cycle to the next style
tmux theme list          every style with a one-line description
tmux theme show cockpit  what a style shows, without switching
```

## Previewing by hand

```
tmux theme preview hacker   put it on the status line, without saving
tmux theme regen            back to the saved style
```

## The styles

```
minimal    the original — two greys, windows left, host and clock right
stats      the original plus live CPU, RAM and load
meters     bar meters (▮▮▮▯▯) for CPU, RAM, disk and battery
brackets   [chips] that match the starship prompt: session, CPU, RAM used/total
dev        git branch of the pane, kube context (RED when it's prod), CPU, RAM
cockpit    two lines: windows on top, full readout below —
           CPU, RAM, load, disk, battery, uptime, host, date
hacker     terminal-green bar at the TOP:  >_ session :: CPU ▮▮▯▯▯ :: MEM
zen        nothing but the window list, centred
```

Readings turn yellow, then red, as they climb. Battery hides itself on
a machine without one; git and kube hide outside a repo / without a
context.

## How it fits with `theme`

```
theme matrix             changes the COLOURS (tmux follows Ghostty)
tmux theme hacker        changes the LAYOUT and what is shown
```

The two are independent: any style works on any theme.

## If something looks wrong

```
tmux theme regen         re-apply the saved style
prefix R                 reload all of tmux.conf
```

Styles live in ~/.config/tmux/styles/ — one file each, add your own by
copying one. Docs: ~/.config/docs/tmux.md, "Status line styles".

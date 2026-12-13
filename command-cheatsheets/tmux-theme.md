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

DevOps
ops        who and where: user@host, SSH, OS, IP, VPN, and the pane's ssh target
cloud      kube context:namespace, AWS profile (region), gcloud, Docker, Terraform
sre        two lines: identity + contexts on top, machine health below
server     for tmux ON a box: host banner at the top, coloured by environment
k8s        context:namespace + LIVE pod counts: ready/total, pending, failing,
           nodes ready/total, and how old the numbers are
```

The `k8s` style is the only one that asks a cluster. It runs `kubectl get pods -A`
and `kubectl get nodes` in the background at most every 30 s and caches the
answer, so the bar never waits:

```
pods …               no answer yet (first few seconds)
pods unreachable     kubectl failed: login expired, VPN down, cluster gone
TMUX_K8S_TTL=60      refresh less often (set in your shell before starting tmux)
TMUX_K8S_SCOPE=namespace   count only the current namespace (big clusters,
                     or when you can't list pods cluster-wide)
```

Colours that mean something:

```
red        prod / prd / live in a host, context, profile or project name
yellow     staging / stg / uat / preprod
green      dev / test / local / sandbox
red user   you are root
-> target  the ACTIVE pane is ssh'd there (the bar describes the machine
           tmux runs on, so this is how a remote pane shows)
```

Readings (CPU, RAM, disk) turn yellow, then red, as they climb. Battery hides itself on
a machine without one; git and kube hide outside a repo / without a
context.

## How it fits with `theme`

```
theme matrix             changes the COLOURS of everything, tmux included
theme matrix tmux        changes only tmux's colours
theme reset tmux         tmux back on the shared theme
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

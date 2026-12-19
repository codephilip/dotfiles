# Virtual machines

Linux VMs on a Mac, defined in YAML and run by [Lima](https://lima-vm.io).
The recipes live in `~/.config/lima/` and the `vm` script creates VMs from
them. They need an Apple silicon Mac.

```bash
vm recipes                   # what's available
vm new kali                  # create and start
vm sh kali                   # open a shell
vm stop kali
vm start kali
vm delete -f kali            # throw it away; ~/vms/kali is kept
```

| Recipe | What it is |
|---|---|
| `kali` | Kali command line. Own IP behind NAT, can't reach the Mac's `127.0.0.1` |
| `ubuntu` | Clean Ubuntu LTS server, with its ports on the Mac's `localhost` |

!!! tip "In the terminal"
    `lima-commands` prints these commands plus the recipes and VMs on this
    machine. `lima-commands --full` opens the notes in `lima/README.md`.

## Choosing packages

```bash
vm new kali kali-full -p "kali-linux-headless nuclei subfinder"
```

`-p` replaces the recipe's default list. To add to an existing VM:

```bash
vm stop kali-full
vm edit kali-full --set '.param.packages += " wfuzz"'
vm start kali-full
```

## What is kept where

| Path | Contents | In git |
|---|---|---|
| `~/.config/lima/*.yaml` | Recipes | yes |
| `~/.cache/vm-images/` | Unpacked images, downloaded again if missing | no |
| `~/.lima/<name>/` | The VMs | no |
| `~/vms/<name>/` | Shared folder, `/mnt/share` in the VM | no |

Changing a recipe doesn't change VMs already made from it. Delete and
recreate them.

!!! warning "NAT is not containment"
    Kali can still reach the LAN, any VPN or Tailscale routes the Mac has, and
    Mac services that listen on all interfaces, such as SSH and screen sharing.

## Full desktop: UTM

[UTM](https://mac.getutm.app) is the option when you want a whole Linux
desktop in a window. Install it with `brew install --cask utm`, then boot the
Apple silicon (ARM64) installer from
[kali.org](https://www.kali.org/get-kali/#kali-installer-images).

| | Lima | UTM |
|---|---|---|
| Interface | Shell | Desktop in a window |
| Setup | YAML, automatic | Click through an installer |
| Rebuild | One command | By hand |

Starting settings for a Kali desktop:

| Setting | 16 GB Mac | 24 GB or more | Why |
|---|---|---|---|
| Type | Virtualize | Virtualize | Emulate is far slower; only for Intel (x86) systems |
| Memory | 4 GB | 8 GB | The desktop, a browser and Burp Suite add up |
| CPU cores | 4 | 4 | Leaves the rest for macOS |
| Disk | 64 GB | 64 GB | Room for the tools, captures and wordlists |
| Network | Shared Network | Shared Network | NAT, like the Lima recipe. Bridged puts the VM on the LAN |

These are starting points, not requirements. Memory and CPU are easy to change
later with the VM shut down; growing the disk also means resizing the partition
inside Linux, so be generous there. Keep the memory of all running VMs, Lima's
included, to about half of the Mac's.

For one or two GUI tools, such as Burp Suite or Wireshark, run them on the Mac
and keep Kali in Lima.

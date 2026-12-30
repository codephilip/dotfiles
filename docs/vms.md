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

## Commands

`vm new`, `vm sh` and `vm recipes` are ours. Everything else is passed straight
to `limactl`, so any of its commands work after `vm`. There are no shorter
aliases.

| Command | Does |
|---|---|
| `vm` | Print the usage |
| `vm recipes` | List the recipes |
| `vm new kali` | Create and start a VM called `kali` |
| `vm new kali lab` | The same recipe, with the VM named `lab` |
| `vm new kali lab -p "nmap sqlmap"` | The same, with these packages instead of the recipe's |
| `vm list` | Every VM, whether it's running, and its CPUs, memory and disk |
| `vm sh kali` | Open a shell in the VM's home directory |
| `vm sh kali nmap --version` | Run one command and come back |
| `vm start kali` / `vm stop kali` | Boot / shut down, which frees its memory |
| `vm restart kali` | Reboot it |
| `vm edit kali --memory 8` | Change its RAM in GB (`--cpus 2` for cores). Stop it first |
| `vm clone kali kali-2` | Copy a VM. Stop it first |
| `vm delete -f kali` | Delete the VM. `~/vms/kali` is kept |

## Recipes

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

The first word is the recipe, the second is just a name for the VM. Only `-p`
changes what's installed: `vm new kali kali-full` without it is a basic Kali
called `kali-full`.

`-p` replaces the recipe's default list. To add to an existing VM:

```bash
vm stop kali-full
vm edit kali-full --set '.param.packages += " wfuzz"'
vm start kali-full --timeout=30m
```

## Memory on each Mac

Both recipes are set to 4 GB of RAM, whichever Mac they run on.
Keep all running VMs together to about half the Mac's RAM:

| Mac's RAM | For all running VMs | In practice |
|---|---|---|
| 8 GB (the M1 MacBook Air) | 4 GB | One VM at a time |
| 16 GB | 8 GB | Two VMs, or one raised to 8 GB |
| 24 GB | 12 GB | Three VMs, or one at 8 GB and one at 4 GB |
| 32 GB or more | 16 GB or more | Four VMs, or two raised to 8 GB |

To give one VM more on a bigger Mac:

```bash
vm stop kali
vm edit kali --memory 8      # in GB
vm start kali
```

`lima-commands --full` shows how to check what a Mac has.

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
| Hardware OpenGL acceleration | Off | Off | Leave it unticked during setup. With it on, the Kali installer stops at a blank screen |

These are starting points, not requirements. Memory and CPU are easy to change
later with the VM shut down; growing the disk also means resizing the partition
inside Linux, so be generous there. Keep the memory of all running VMs, Lima's
included, to about half of the Mac's.

To create it:

1. **Virtualize → Other**, then pick the ISO as the boot image. The file name
   should end in `installer-arm64.iso`.
2. Leave **hardware OpenGL acceleration** unticked, and use the settings above.
3. Start the VM and go through the installer.
4. At software selection, keep **Kali desktop environment**, **Xfce** and the
   **default** tools ticked. Xfce is Kali's default and the lightest desktop;
   GNOME and KDE Plasma are slower without graphics acceleration. Space ticks
   an item, Tab moves to Continue.
5. When it finishes and restarts, **clear the ISO or the installer opens
   again**. Shut the VM down, select it in UTM's main window, scroll to
   **CD/DVD**, click the ISO's name and choose **Clear**. Then press play.

!!! warning "Back at the installer after installing?"
    Don't reinstall. Kali is on the disk, but the VM boots the ISO first, and
    restarting doesn't eject it. Do step 5.

[Kali's UTM guide](https://www.kali.org/docs/virtualization/install-utm-guest-vm/)
installs through a Serial device instead. That wasn't needed here with
acceleration off.

### If the installer misbehaves

| Problem | Try |
|---|---|
| Blank screen with a flashing `-` | Acceleration was left on. Shut down, then under **Edit → Display** change `virtio-gpu-gl-pci` to `virtio-gpu-pci` |
| Still blank | Choose **Install**, not **Graphical install**. Failing that, under **Edit → Devices → New**, add a **Serial** device and install through its text window. Remove it afterwards |
| Installer starts again after it finished | Clear the ISO (step 5). If it still happens, check you opened the right VM: failed attempts stay in UTM's list, and one with the ISO added as its hard disk always opens the installer |
| Won't boot at all | Check the ISO is `arm64`, not `amd64` |

Keep **Virtualize** on throughout. It is separate from OpenGL acceleration.

For one or two GUI tools, such as Burp Suite or Wireshark, run them on the Mac
and keep Kali in Lima.

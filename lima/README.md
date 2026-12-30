# Lima VMs

Linux VMs for Apple silicon Macs, one YAML recipe per file. The `vm` script
(`scripts/vm`) creates them. `lima-commands` prints the cheat sheet.

## Setup on a new Mac

```bash
brew install lima        # also in `make tools`
vm new kali
vm sh kali
```

## Commands

| Command | Does |
|---|---|
| `vm recipes` | List the recipes in this folder |
| `vm new kali` | Create and start a VM called `kali` |
| `vm new kali lab -p "nmap sqlmap"` | Name it `lab` and replace the default package list |
| `vm list` | Every VM and its status |
| `vm sh kali` | Open a shell |
| `vm sh kali nmap --version` | Run one command |
| `vm stop kali` / `vm start kali` | Shut down / boot |
| `vm restart kali` | Reboot |
| `vm clone kali kali-2` | Copy a VM (stop it first) |
| `vm delete -f kali` | Delete it. `~/vms/kali` is kept |

`vm new`, `vm sh` and `vm recipes` are ours. Anything else goes straight to
`limactl`, so `vm edit`, `vm clone` and `vm --version` work too.

## How `vm new` works

```
vm new kali kali-full -p "kali-linux-headless nuclei subfinder"
       │    │         └ apt packages, replacing the recipe's list (optional)
       │    └ name for this VM (optional, defaults to the recipe's name)
       └ recipe: lima/kali.yaml
```

**The name doesn't affect what gets installed.** `vm new kali kali-full`
without `-p` is the same basic Kali as `vm new kali`, under another name.

It downloads the image if it isn't cached, creates `~/vms/<name>`, then boots
the VM and installs the packages. Each VM has its own disk, so one recipe can
make several.

Forgot `-p`? Add the packages to the VM you have. They install on the next boot:

```bash
vm stop kali-full
vm edit kali-full --set '.param.packages += " kali-linux-headless nuclei subfinder"'
vm start kali-full --timeout=30m
```

## How much memory (RAM) to give a VM

A recipe's `memory:` is the most RAM each VM can use while it runs. Both
recipes are set to 4 GB **on every Mac**; nothing adjusts to the machine. Keep all running VMs together to about half the Mac's RAM:

| Mac's RAM | For all running VMs | In practice |
|---|---|---|
| 8 GB (the M1 MacBook Air) | 4 GB | One VM at a time |
| 16 GB | 8 GB | Two VMs, or one raised to 8 GB |
| 24 GB | 12 GB | Three VMs, or one at 8 GB and one at 4 GB |
| 32 GB or more | 16 GB or more | Four VMs, or two raised to 8 GB |

Stopped VMs use disk but no RAM. To see what a Mac has (`mac-mini-1`, say),
run this on it:

```bash
echo "$(($(sysctl -n hw.memsize) / 1073741824)) GB RAM, $(sysctl -n hw.ncpu) cores"
df -h ~                      # free disk: the full Kali toolset needs about 10 GB
```

To change one VM without touching the recipe:

```bash
vm stop kali
vm edit kali --memory 8      # in GB; --cpus 2 works the same way
vm start kali
```

## Recipes

| File | What it is |
|---|---|
| `kali.yaml` | Kali, command line only. Basic tools unless you pass `-p` |
| `ubuntu.yaml` | Clean Ubuntu LTS server |

The usual Kali toolset:

```bash
vm new kali kali-full -p "kali-linux-headless nuclei subfinder"
```

It takes several minutes and about 10 GB of disk.

## Check it works

```bash
vm sh kali ip -br -4 addr                  # lima0 is the VM's own IP
vm sh kali curl -sI https://www.kali.org   # internet and DNS
vm sh kali nmap -sV -p 22 localhost        # nmap finds the VM's own SSH
```

With the full toolset (`kali-linux-headless`):

```bash
vm sh kali-full msfconsole --version
vm sh kali-full sqlmap --version
vm sh kali-full searchsploit openssh       # search the offline exploit database
```

A first real scan, of the Mac itself from inside Kali:

```bash
vm sh kali
sudo nmap -sS -F $(ip route show default dev lima0 | awk '{print $3}')
```

Only scan machines you own or have written permission to test.

## Good to know

- **Save work in `/mnt/share`** (`~/vms/<name>` on the Mac). Deleting a VM
  deletes everything else in it.
- **Editing a recipe doesn't change existing VMs.** Delete and recreate them.
- **No ISO or image goes in git.** Images are downloaded to
  `~/.cache/vm-images` when missing.
- **This repo is public.** Keep targets, IPs and credentials out of recipes.

## Moving to a new Kali release

Kali removes old images eventually. Pick a release from
<https://kali.download/cloud-images/>, then in `kali.yaml` update `vm-image`,
`vm-sha256` (from that folder's `SHA256SUMS`, the `arm64.tar.xz` line) and the
version in the image `location`.

## Want a full desktop?

Use [UTM](https://mac.getutm.app) (`brew install --cask utm`) with Kali's
ARM64 installer ISO. See [docs/vms.md](../docs/vms.md#full-desktop-utm) for
when that makes sense, and for networking.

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
| `vm stop kali` / `vm start kali` | Shut down / boot |
| `vm delete -f kali` | Delete it. `~/vms/kali` is kept |

`vm new`, `vm sh` and `vm recipes` are ours. Anything else goes straight to
`limactl`, so `vm edit`, `vm clone` and `vm --version` work too.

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

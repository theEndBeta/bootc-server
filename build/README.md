# Build ISO

Build an live ISO based on Fedora rawhide + anaconda for installing `forge.larkspur.casa/theendbeta/fedora-bootc` (or derived images).


## Building ISO

From this directory (['/build/'](/build)), run:

```bash
just build
```

The image to be built from (`build-ref`) and installed (`payload_ref`) can be configured by editing
the [justfile](./justfile).


## Installation

1. Write ISO to disk (or otherwise make available to end device)

2. Boot ISO, and switch to tmux tab 2 (`ctrl+b 2`)

3. Edit `/usr/lib/repart.d/*.conf` files as necessary (see [Default Partitions](#default-partitions))


4. Run Installer:

  ```bash
  just install </dev/my-disk>
  ```




## Default Partitions

[man systemd-repart(8)](https://www.man7.org/linux/man-pages/man8/systemd-repart.service.8.html)
[systemd-repart -- ArchWiki](https://wiki.archlinux.org/title/Systemd-repart)

---------------
| Type | Label | Format | Min | Max |
----------
| bios-grub | BIOS-BOOT | -- | 1M | 8M 
| esp | ESP | vfat | 2048M | 2048M 
| root | rootfs | btrfs | 30G | 80G 
| linux-generic | data | btrfs | -- | --
--------------


#### `data` Partition

* Will take up the remaining space on the drive (as the final partition)
* Has two top-level subvolumes, `/@data` and `/@containers`, intended for application data and
container images, respectively

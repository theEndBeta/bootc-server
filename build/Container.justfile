image := "containers-storage:forge.larkspur.casa/theendbeta/fedora-bootc-repart:45-latest"

[private]
default:
  @just --list

# Wipe all partition information from the given disk
[confirm("Wipe " + disk + "?")]
wipe-disk disk:
  sfdisk --delete "{{ disk }}"

# Mount a tmpfs to /var/tmp with limit of 90% of RAM (fixes most OOM errors)
mount-tmp:
  umount /var/tmp || true
  mount -t tmpfs -o size=90% tmpfs /var/tmp

# Install the image to given disk using default settings (repart.d, composefs)
to-disk disk *FLAGS: mount-tmp
  bootc install to-disk \
    --wipe \
    --run-repart \
    --source-imgref "{{ image }}" \
    --composefs-backend \
    {{ FLAGS }} \
    "{{ disk }}"

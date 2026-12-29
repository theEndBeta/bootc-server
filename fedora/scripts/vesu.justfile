[private]
default:
  @just --list

# Re-copy the default justfile into home dir
[group('util')]
refresh-justfile:
  cp /usr/local/share/vesu/justfile $HOME/.justfile

# Open shell as podman user
as-podman:
  doas machinectl shell podman@.host

# Run a command as podman user
podman *ARGS:
  doas -u podman podman {{ ARGS }}

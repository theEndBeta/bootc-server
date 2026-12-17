#!/usr/bin/env bash
set -e -o pipefail

pkg_file=/usr/local/share/bootc/packages.json

# Install wanted packages
pkgs_str=$(jq -r '.add | flatten | @sh' "${pkg_file}")
declare -a pkgs="($pkgs_str)"
dnf -y --no-docs --refresh install --allowerasing "${pkgs[@]}"

# Remove unwanted/uneeded/unuseful
pkgs_str=$(jq -r '.remove | flatten | @sh' "${pkg_file}")
declare -a pkgs="($pkgs_str)"
dnf -y remove "${pkgs[@]}"

dnf -y autoremove
dnf clean all

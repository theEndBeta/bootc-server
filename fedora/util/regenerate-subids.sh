#!/usr/bin/bash

users=("podman" "vesu")

range=65536
base=1000001

root="./system/etc"

mkdir -p "$root"
rm -fv "${root}/subuid" "${root}/subgid"

for idx in "${!users[@]}"; do
  echo "${users[$idx]}:$((base + (range * idx))):$range" >>"${root}/subuid"
  echo "${users[$idx]}:$((base + (range * idx))):$range" >>"${root}/subgid"
done

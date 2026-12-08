#!/usr/bin/bash
set -eu

# TAG - base tag
# APP - image name (without path/user in repo)
# PUSH_LARKSPUR - inputs.push-larkspur ("true", "false", "")
# PUSH_QUAY - inputs.push-quay ("true", "false", "")

ts="$(date +'%Y%m%d%H%M')"

declare -a tags

echo "Tagging for $APP:$TAG"

if [ "$FORGEJO_EVENT_NAME" != "workflow_dispatch" ] || [ "$PUSH_LARKSPUR" == "true" ]; then
  larkspur_image="${FORGEJO_SERVER_URL#https://}/${FORGEJO_REPOSITORY_OWNER,,}/$APP"
  tags+=(
    "$larkspur_image:$TAG"
    "$larkspur_image:$TAG-${ts}"
  )

  if [ "$FORGEJO_REF_NAME" = "main" ]; then
    tags+=("$larkspur_image:latest")
  fi
fi

if [ "$FORGEJO_EVENT_NAME" != "workflow_dispatch" ] || [ "$PUSH_QUAY" == "true" ]; then
  quay_image="quay.io/theendbeta/$APP"
  tags+=(
    "$quay_image:$TAG"
    "$quay_image:$TAG-${ts}"
  )

  if [ "$FORGEJO_REF_NAME" = "main" ]; then
    tags+=("$quay_image:latest")
  fi
fi

for tag in "${tags[@]}"; do
  echo " -- tag: $tag"
  podman tag "$APP:$TAG" "$tag"
done

for tag in "${tags[@]}"; do
  echo " -- push: $tag"
  podman push "$APP:$TAG" "$tag"
done

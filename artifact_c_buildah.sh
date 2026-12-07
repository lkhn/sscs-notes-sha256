#!/usr/bin/env bash

set -x

artifact_blob=${1:?'No artifact provided.'}
image_repository=${2:-lkhn/sscs-notes}

# Use scratch image to save some traffic and storage.
# artifact_c is a dynamically linked binary, so it will not work on a scratch image.
# ctr=$(buildah from docker.io/library/debian:trixie-slim)
ctr=$(buildah from scratch)
buildah add "$ctr" "$artifact_blob" "/usr/local/bin/${artifact_blob}"
buildah config --cmd "/usr/local/bin/${artifact_blob}" "$ctr"
buildah commit --rm --iidfile image_id.txt "$ctr" "${image_repository}:artifact-c-amd64"

#!/bin/bash
set -euo pipefail
source /app/common.sh

INPUT_REMOTE=$(jq -r '.input.remote' <<< "$JOB_JSON")
INPUT_PATH=$(jq -r '.input.path' <<< "$JOB_JSON")

INPUT_FILE="$WORKDIR/input.mkv"

log "Downloading $INPUT_REMOTE:$INPUT_PATH"
rclone copyto \
  "$INPUT_REMOTE:$INPUT_PATH" \
  "$INPUT_FILE"

[[ -s "$INPUT_FILE" ]] || die "Downloaded file is empty"
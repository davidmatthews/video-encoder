#!/bin/bash
set -euo pipefail

source /app/common.sh

require_bins jq rclone HandBrakeCLI mkvmerge ab-av1

WORKDIR="$(mktemp -d)"
log "Workdir: $WORKDIR"

exit 0
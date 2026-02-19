#!/bin/bash
set -euo pipefail

# Placeholder implementation
cat <<'EOF'
{
  "job_id": "example-001",
  "input": {
    "remote": "s3src",
    "path": "input/video.mkv"
  },
  "output": {
    "remote": "s3dst",
    "path": "output/video.mkv"
  },
  "handbrake": {
    "preset": "HQ 1080p30"
  }
}
EOF
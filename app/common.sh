#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

log() {
  echo "[$(date -Is)] $*"
}

die() {
  log "FATAL: $*"
  exit 1
}

require_bin() {
  command -v "$1" >/dev/null 2>&1 || die "Missing required binary: $1"
}

require_bins() {
  for b in "$@"; do require_bin "$b"; done
}

WORKDIR=""
cleanup() {
  if [[ -n "${WORKDIR}" && -d "${WORKDIR}" ]]; then
    log "Cleaning up $WORKDIR"
    rm -rf "$WORKDIR"
  fi
}

on_error() {
  log "ERROR at line $LINENO"
}

on_term() {
  log "Received termination signal"
  exit 1
}

trap cleanup EXIT
trap on_error ERR
trap on_term TERM INT
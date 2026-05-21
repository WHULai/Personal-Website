#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$ROOT_DIR/.env.local"
BLOG_DIR="$ROOT_DIR/blog"
BLOG_DIST_DIR="$BLOG_DIR/dist"
SITE_DIR="$ROOT_DIR/site"
SITE_BLOG_DIR="$SITE_DIR/Blogs"

log() {
	printf "\n==> %s\n" "$1"
}

fail() {
	printf "Error: %s\n" "$1" >&2
	exit 1
}

require_command() {
	command -v "$1" >/dev/null 2>&1 || fail "Missing required command: $1"
}

[[ -f "$ENV_FILE" ]] || fail "Missing $ENV_FILE. Copy .env.example to .env.local and fill it in."

set -a
# shellcheck disable=SC1090
source "$ENV_FILE"
set +a

: "${DEPLOY_HOST:?Set DEPLOY_HOST in .env.local}"
: "${DEPLOY_PATH:?Set DEPLOY_PATH in .env.local}"

require_command pnpm
require_command rsync
require_command ssh

log "Building Astro blog"
pnpm --dir "$BLOG_DIR" build

log "Refreshing site/Blogs"
rm -rf "$SITE_BLOG_DIR"
mkdir -p "$SITE_BLOG_DIR"
rsync -a --delete "$BLOG_DIST_DIR/" "$SITE_BLOG_DIR/"

log "Syncing site to remote server"
rsync -az --delete -e ssh "$SITE_DIR/" "${DEPLOY_HOST}:${DEPLOY_PATH%/}/"

if [[ -n "${DEPLOY_CHOWN:-}" ]]; then
	log "Updating remote ownership"
	printf -v remote_owner "%q" "$DEPLOY_CHOWN"
	printf -v remote_path "%q" "$DEPLOY_PATH"
	ssh "$DEPLOY_HOST" "sudo chown -R -- $remote_owner $remote_path"
fi

log "Deployment complete"

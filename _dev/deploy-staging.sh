#!/usr/bin/env bash
# Usage: _dev/deploy-staging.sh. Uploads the committed HEAD to https://staging.amken.net, served by the eshop server's
# Caddy (eshop's deploy/proxy/Caddyfile). DEPLOY_HOST is an SSH host (default: the alias `eshop` in ~/.ssh/config).
set -euo pipefail

host=${DEPLOY_HOST:-eshop}
cd "$(dirname "$0")/.."
if [ -n "$(git status --porcelain)" ]; then
  echo "commit first: staging gets the committed HEAD" >&2
  exit 1
fi

# --exclude '_*' leaves out what GitHub Pages leaves out, this folder included.
git archive HEAD | ssh "$host" 'cd /opt/eshop/staging-site && find . -mindepth 1 -delete && tar -x --exclude "_*"'
echo "$(git rev-parse --short HEAD) is on https://staging.amken.net"

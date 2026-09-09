#!/bin/zsh
# foreground color
fg_rgb() {
  local r=$1 g=$2 b=$3
  printf '\033[38;2;%d;%d;%dm' "$r" "$g" "$b"
}
# background color
bg_rgb() {
  local r=$1 g=$2 b=$3
  printf '\033[48;2;%d;%d;%dm' "$r" "$g" "$b"
}
# reset
reset() { printf '\033[0m'; }


set -euo pipefail

SCRIPT_DIR="${0:A:h}"
ROOT_DIR="$SCRIPT_DIR"

ASTRO_DIR="$ROOT_DIR/blog"
SITE_DIR="$ROOT_DIR/site"

bg_rgb 17 50 93; echo "Building the Astro project..."; reset
echo

cd "$ASTRO_DIR"
npm run build > /dev/null

bg_rgb 50 80 131; echo "Removing old Blogs directory..."; reset
echo

rm -rf "$SITE_DIR/Blogs"

bg_rgb 115 107 157; echo "Moving built files to Blogs directory..."; reset
echo

mv "$ASTRO_DIR/dist" "$SITE_DIR/Blogs"

HOST="root@39.105.214.89"
SRC="$SITE_DIR/"
DST="/var/www/weilai.group"
SITE_HOST="www.weilai.group"
ORIGIN_IP="${HOST#*@}"

ssh "$HOST" "install -d -o root -g root -m 0755 -- '$DST'"

bg_rgb 183 131 175; echo "Syncing files to remote server..."; reset
echo

rsync -az --delete --delete-delay --delay-updates \
      --chmod=Du=rwx,Dgo=rx,Fu=rw,Fgo=r \
      -e "ssh" \
      "$SRC" "$HOST:$DST/"

bg_rgb 245 166 115; echo "Updating permissions on remote server..."; reset
echo

ssh "$HOST" \
  "chown -R root:root -- '$DST' && \
   find '$DST' -type d -exec chmod 0755 {} + && \
   find '$DST' -type f -exec chmod 0644 {} +"

bg_rgb 245 185 118; echo "Verifying deployed homepage..."; reset
echo

local_index_sha="$(shasum -a 256 "${SRC}index.html" | awk '{print $1}')"
remote_index_sha="$(ssh "$HOST" "sha256sum '$DST/index.html'" | awk '{print $1}')"
live_index_sha="$(curl --noproxy '*' --insecure --fail --silent --show-error \
  --resolve "$SITE_HOST:443:$ORIGIN_IP" \
  "https://$SITE_HOST/" | shasum -a 256 | awk '{print $1}')"

if [[ "$local_index_sha" != "$remote_index_sha" ]]; then
  echo "Deployment verification failed: local and remote index.html differ." >&2
  exit 1
fi

if [[ "$local_index_sha" != "$live_index_sha" ]]; then
  echo "Deployment verification failed: Nginx is not serving the deployed index.html." >&2
  exit 1
fi

bg_rgb 245 198 122; echo "Removing empty directories in html5up-dimension..."; reset
echo

find "$SITE_DIR" \
     -mindepth 1 \
     -type d \
     -empty \
     -delete

bg_rgb 252 219 114; echo "Deployment completed successfully!"; reset

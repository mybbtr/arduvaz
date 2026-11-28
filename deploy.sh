#!/usr/bin/env bash
# Builds and imports the Arduvaz theme into the local MyBB container.
set -euo pipefail

THEME_DIR="$(cd "$(dirname "$0")" && pwd)"

# Local setup is read from an env file when present; otherwise set the variables yourself:
#   MYBB_SRC        host path of the MyBB install
#   MYBB_CONTAINER  container name (default: mybb)
#   MYBB_ROOT       MyBB install path inside the container (default: /var/www/html/)
#   THEME_C         this directory's path inside the container (default: /var/www/theme)
ENV_FILE="${MYBB_ENV:-$HOME/Development/Services/mybb/env.sh}"
if [ -z "${MYBB_SRC:-}" ] && [ -f "$ENV_FILE" ]; then
	. "$ENV_FILE"
	THEME_C="$(mybb_path "$THEME_DIR")"
fi
: "${MYBB_SRC:?Set MYBB_SRC to the local MyBB directory}"
MYBB_CONTAINER="${MYBB_CONTAINER:-mybb}"
MYBB_ROOT="${MYBB_ROOT:-/var/www/html/}"
THEME_C="${THEME_C:-/var/www/theme}"

# Theme script and images are copied (a single-file bind mount would keep serving the old inode after edits)
cp "$THEME_DIR/jscripts/arduvaz.js" "$MYBB_SRC/jscripts/arduvaz.js"
rm -rf "$MYBB_SRC/images/arduvaz"
cp -r "$THEME_DIR/images" "$MYBB_SRC/images/arduvaz"

docker exec -e MYBB_ROOT="$MYBB_ROOT" "$MYBB_CONTAINER" php "$THEME_C/build.php" "$@"
docker exec "$MYBB_CONTAINER" chown -R www-data:www-data "${MYBB_ROOT}cache/themes"
docker exec "$MYBB_CONTAINER" chown "$(id -u):$(id -g)" "$THEME_C/dist/arduvaz-theme.xml"

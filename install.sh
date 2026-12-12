#!/bin/sh
# Install or update PlexMonitor with Docker, in one step:
#   curl -fsSL https://raw.githubusercontent.com/mrpaulwasserman/plexmonitor-download/main/install.sh | sh
#
# It makes ~/plexmonitor with a docker-compose.yml (nothing to edit: PlexMonitor uses the server's time zone and runs as
# you), picks a free port from 8790 to 8799, starts PlexMonitor and prints the link to finish setting it up.
# Run it again any time to update PlexMonitor; your settings, sign-in and library are kept.
#
# Optional settings, put in front of "sh":  ... | PLEXMONITOR_DIR=/srv/plexmonitor PLEXMONITOR_PORT=8795 sh
#   PLEXMONITOR_DIR     where to keep it (default ~/plexmonitor)
#   PLEXMONITOR_PORT    the port to use (default: the first free one from 8790)
#   PLEXMONITOR_IMAGE   the image (default ghcr.io/mrpaulwasserman/plexmonitor:latest)
set -eu

DIR=${PLEXMONITOR_DIR:-$HOME/plexmonitor}
IMAGE=${PLEXMONITOR_IMAGE:-ghcr.io/mrpaulwasserman/plexmonitor:latest}

say() { printf '%s\n' "$*"; }
fail() { printf 'PlexMonitor install: %s\n' "$*" >&2; exit 1; }

# --- Docker ---------------------------------------------------------------------------------------------------------
command -v docker >/dev/null 2>&1 || fail "Docker isn't installed. Install it first: https://docs.docker.com/engine/install/"
SUDO=""
if ! docker info >/dev/null 2>&1; then
    if [ "$(id -u)" != "0" ] && command -v sudo >/dev/null 2>&1 && sudo docker info >/dev/null 2>&1; then
        SUDO="sudo"   # this user isn't in the docker group: use sudo for docker itself only
    else
        fail "Docker isn't running, or this user can't use it. Start Docker, or add yourself to the docker group."
    fi
fi
if $SUDO docker compose version >/dev/null 2>&1; then
    compose() { (cd "$DIR" && $SUDO docker compose "$@"); }
elif command -v docker-compose >/dev/null 2>&1; then
    compose() { (cd "$DIR" && $SUDO docker-compose "$@"); }
else
    fail "Docker Compose isn't installed. Install the Docker Compose plugin: https://docs.docker.com/compose/install/"
fi

# --- a free port ----------------------------------------------------------------------------------------------------
in_use() {  # is something on this server listening on port $1?
    hex=$(printf '%04X' "$1")
    cat /proc/net/tcp /proc/net/tcp6 2>/dev/null | awk -v p=":$hex" '$4 == "0A" && substr($2, length($2) - 4) == p { f = 1 } END { exit !f }'
}

# --- install or update ----------------------------------------------------------------------------------------------
mkdir -p "$DIR/data"   # made by you, so PlexMonitor runs as you and its files are yours
if [ -f "$DIR/docker-compose.yml" ]; then
    say "Updating PlexMonitor in $DIR"
    compose pull -q || say "(Couldn't download a newer image; using the one already here.)"
    PORT=$(sed -n 's/.*PLEXMONITOR_PORT: *"\{0,1\}\([0-9]*\).*/\1/p' "$DIR/docker-compose.yml" | head -n 1)
else
    PORT=${PLEXMONITOR_PORT:-}
    if [ -z "$PORT" ]; then
        for p in 8790 8791 8792 8793 8794 8795 8796 8797 8798 8799; do
            if ! in_use "$p"; then PORT=$p; break; fi
        done
        [ -n "$PORT" ] || fail "Ports 8790 to 8799 are all in use. Run again with PLEXMONITOR_PORT=<a free port>."
    fi
    say "Installing PlexMonitor in $DIR (port $PORT)"
    cat > "$DIR/docker-compose.yml" <<EOF
# PlexMonitor: made by install.sh. Run install.sh again, or "docker compose pull && docker compose up -d", to update.
services:
  plexmonitor:
    image: $IMAGE
    container_name: plexmonitor
    restart: unless-stopped
    network_mode: host                    # PlexMonitor reaches Plex on your network directly
    environment:
      PLEXMONITOR_PORT: "$PORT"
      PLEXMONITOR_BIND: 0.0.0.0           # 0.0.0.0 = every device at home can use the site; 127.0.0.1 = this server only
      PLEXMONITOR_REFRESH_AT: "03:30"     # the starting refresh time (change it in Settings > Schedule), in this server's time zone
    volumes:
      - ./data:/data                      # settings, Plex sign-in, library pages, covers and logs
      - /etc/localtime:/etc/localtime:ro  # this server's time zone
EOF
fi
compose up -d

# --- done -----------------------------------------------------------------------------------------------------------
IP=$(hostname -I 2>/dev/null | awk '{print $1}')
[ -n "$IP" ] || IP=$(ip route get 1.1.1.1 2>/dev/null | awk '{for (i = 1; i < NF; i++) if ($i == "src") print $(i + 1)}')
[ -n "$IP" ] || IP="<this server>"
n=0
while [ $n -lt 30 ] && ! in_use "${PORT:-8790}"; do sleep 1; n=$((n + 1)); done

say ""
if [ -f "$DIR/data/.plex-reports/config.json" ]; then
    say "PlexMonitor is running: http://$IP:${PORT:-8790}/site/"
else
    say "PlexMonitor is running. To finish, open this in any browser at home:"
    say ""
    say "    http://$IP:${PORT:-8790}/setup"
    say ""
    say "Sign in with Plex, choose your server and libraries, and let it build."
fi

# PlexMonitor

PlexMonitor turns your Plex Media Server into a library website: Movies, TV, Music and Audiobooks pages with covers, search and charts, a live **Now playing** view, your watch and listen history, and a Cleanup list of metadata problems.

This is the place to download it, for **Windows** or **Docker**, and to read the user guide.

**Current version: [1.0.10](https://github.com/mrpaulwasserman/plexmonitor-download/releases/tag/v1.0.10)** (what's new is in the release notes)

### ➡️ [Install on Windows](#-install-on-windows) &nbsp;&nbsp;|&nbsp;&nbsp; ➡️ [Install with Docker](#-install-with-docker)

## User guide

- [Read it online](docs/USER-GUIDE.md): installing, setup, and how to use every page of the site.
- [Download the Word version](https://github.com/mrpaulwasserman/plexmonitor-download/raw/main/docs/PlexMonitor-User-Guide.docx): a printable copy with screenshots.

## Windows or Docker?

Both run the same site. The difference is where it runs and who can reach it.

| | Windows app | Docker (Linux server or NAS) |
|---|---|---|
| Best for | Trying PlexMonitor on your own PC | An always-on server everyone at home can use |
| Who can open the site | A browser on the same PC only | Any device on your home network |
| Ask and Ask Claude to fix | With Claude Code signed in on that PC, or a Claude API key | With a Claude API key |
| Installing | Run an installer | One command, or a Portainer stack |

<p><img src="docs/divider.svg" width="100%" height="8" alt=""></p>

# 🪟 Install on Windows

> **For a single Windows 10 or 11 PC.** Download one installer and run it.

1. Go to the [latest release](https://github.com/mrpaulwasserman/plexmonitor-download/releases/latest) and download **PlexMonitor-Setup-&lt;version&gt;.exe** under **Assets**.
2. Run it. If Windows shows "Windows protected your PC", click **More info**, then **Run anyway**. The installer isn't code-signed.
3. Follow the steps: sign in with Plex, choose your server and libraries, and let it build.

It runs on Windows 10 or 11 (64-bit), starts with Windows, keeps an icon by the clock, and refreshes the library on a schedule you set (every day at 3:30 AM to start). Its site opens in a browser on that PC only; to use PlexMonitor from other devices at home, run it in Docker.

- **Update:** run a newer installer and choose **Update**. Your sign-in, settings and library are kept.
- **Change setup later:** right-click the PlexMonitor icon by the clock and choose **Settings and setup**.
- **Uninstall:** Start menu > PlexMonitor > **Uninstall PlexMonitor**, or Windows **Settings > Apps**.

<p><img src="docs/divider.svg" width="100%" height="8" alt=""></p>

# 🐳 Install with Docker

> **For a Linux server or NAS that's always on.** Every device at home can use the site.

The image is published at **`ghcr.io/mrpaulwasserman/plexmonitor`**. It includes the built-in help videos.

### What you need for Docker

- A Linux server or NAS with **Docker** and **Docker Compose** (or **Portainer**), on the same network as your Plex server
- **SSH access** to that server, only if you need to change the Plex sign-in, server or libraries after the first setup
- A **Plex account** that owns the Plex server (or has admin access to it)

### How access works

Everyone who can open the site at `http://<server>:8790/site/` can use **every tool**: Settings, Cleanup, collections, cover downloads, the refresh schedule and **Refresh now**. There's no password, so anyone on your home network can change PlexMonitor's settings and, through Cleanup and collections, your Plex library. Other websites can't send changes, and your Plex token never reaches a browser.

The **setup page** (`/setup`) is open to any browser until the first setup is done. After that, the Plex sign-in, server and library choices can only be changed on the server itself or through an SSH tunnel (see **Changing setup later**). Other devices see a short note instead.

To keep other devices off the site entirely, set `PLEXMONITOR_BIND` to `127.0.0.1`.

### Install

#### The quick way: one command

On the server, run:

```bash
curl -fsSL https://raw.githubusercontent.com/mrpaulwasserman/plexmonitor-download/main/install.sh | sh
```

It makes `~/plexmonitor`, picks a free port, starts PlexMonitor and prints a link such as `http://192.168.1.20:8790/setup`. Open that link in any browser at home, sign in with Plex, choose your server and libraries, and let it build. The first build downloads every cover, so a large library can take several minutes.

Run the same command again any time to update PlexMonitor. Your settings, sign-in and library are kept.

#### With Portainer

1. In Portainer, open **Stacks**, then **Add stack**. Name it `plexmonitor`.
2. Paste this into the **Web editor**:

   ```yaml
   services:
     plexmonitor:
       image: ghcr.io/mrpaulwasserman/plexmonitor:latest
       container_name: plexmonitor
       restart: unless-stopped
       network_mode: host
       environment:
         PLEXMONITOR_PORT: "8790"
         PLEXMONITOR_BIND: 0.0.0.0
         PLEXMONITOR_REFRESH_AT: "03:30"
         # PLEXMONITOR_HOSTS: "plexserver.lan"   # extra names you open the site by
       volumes:
         - plexmonitor-data:/data
         - /etc/localtime:/etc/localtime:ro
   volumes:
     plexmonitor-data:
   ```

3. Click **Deploy the stack**, then open `http://<server>:8790/setup` in any browser at home.

To update, open the stack and click **Update the stack** with **Re-pull image and redeploy** turned on. PlexMonitor's data lives in the Docker volume `plexmonitor-data`.

#### By hand

1. On the server, make a folder and download the compose file into it:

   ```bash
   mkdir -p ~/plexmonitor/data && cd ~/plexmonitor
   curl -fsSLO https://raw.githubusercontent.com/mrpaulwasserman/plexmonitor-download/main/docker-compose.yml
   ```

2. Start it. Nothing needs editing: PlexMonitor uses the server's time zone and runs as the owner of `data`. Change `PLEXMONITOR_PORT` only if something else uses port 8790.

   ```bash
   docker compose up -d
   ```

3. In any browser at home, open **http://&lt;server&gt;:8790/setup**. Sign in with Plex, choose your server and libraries, and let it build.

The library refreshes itself every day at 3:30 AM (server time) to start. Change how often in **Settings > Refresh Schedule**: every day at a time, every so many minutes, hours or days, or off. To refresh sooner, click **Refresh now** there.

### Settings

| Variable | Default | Meaning |
|---|---|---|
| `PLEXMONITOR_PORT` | `8790` | Port to listen on (8787–8799) |
| `PLEXMONITOR_BIND` | `0.0.0.0` in the compose file, `127.0.0.1` in the image | `0.0.0.0` lets every device at home use the site; `127.0.0.1` keeps it to the server (or an SSH tunnel) |
| `PLEXMONITOR_HOSTS` | (none) | Extra host names you open the site by, comma-separated. The site always answers to its IP address, `localhost` and the server's own name; any other name is refused, so another website can't read it through a name of its own |
| `PLEXMONITOR_REFRESH_AT` | `03:30` | The starting refresh schedule: every day at this time, in the server's time zone; empty starts with it off. Once a schedule is saved in **Settings > Refresh Schedule**, that one is used instead |
| `TZ` | the server's time zone (from `/etc/localtime`) | Set it, for example `Europe/London`, only if the server's own time zone is wrong or `/etc/localtime` isn't mounted |
| `PUID` / `PGID` | the owner of the data folder (`1000` for a new Docker volume) | The user PlexMonitor runs as; its files in the data folder belong to this user |

### Your data

Everything PlexMonitor keeps is in `./data` next to the compose file (with Portainer, in the `plexmonitor-data` volume):

- `data/.plex-reports`: settings and your Plex sign-in
- `data/Plex Reports`: library pages, covers and logs

Back up that folder to keep everything, or delete it to start over. It holds your Plex sign-in, so keep it private.

### Update

Run the install command again, or:

```bash
cd ~/plexmonitor
docker compose pull
docker compose up -d
```

Your `data` folder is kept. With Portainer, update the stack with **Re-pull image and redeploy** turned on.

### Good to know

- **Claude in Docker needs an API key.** Ask and Ask Claude to fix work once you add a Claude API key from Anthropic in **Settings › Claude** (from a browser on the server, or through the SSH tunnel below). The image includes Claude Code. Without a key, Cleanup still lists problems and lets you exclude items.
- **Changing setup later** (Plex sign-in, server or libraries): on your PC, open an SSH tunnel with the same port on both sides, `ssh -N -L 8790:127.0.0.1:8790 <user>@<server>`, then open `http://localhost:8790/setup`. Close the tunnel when you're done.
- **Logs:** open **About** on the site to read or download them, or run `docker logs plexmonitor`. They're also in `data/Plex Reports/logs`.

PlexMonitor isn't affiliated with or endorsed by Plex, Inc.

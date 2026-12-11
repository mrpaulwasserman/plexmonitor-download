# PlexMonitor for Docker

PlexMonitor turns your Plex Media Server into a library website: Movies, TV, Music and Audiobooks pages with covers, search and charts, a live **Now playing** view, your watch and listen history, and a Cleanup list of metadata problems. This repository has what you need to run it in Docker on a Linux server or NAS.

The image is published at **`ghcr.io/mrpaulwasserman/plexmonitor`**. It includes the built-in help videos.

## On Windows?

You don't need Docker. Download the Windows installer instead:

1. Go to the [latest release](https://github.com/mrpaulwasserman/plexmonitor-docker/releases/latest) and download **PlexMonitor-Setup-&lt;version&gt;.exe** under **Assets**.
2. Run it. If Windows shows "Windows protected your PC", click **More info**, then **Run anyway**. The installer isn't code-signed.
3. Follow the steps: sign in with Plex, choose your server and libraries, and let it build.

It runs on Windows 10 or 11 (64-bit), starts with Windows, keeps an icon by the clock, and refreshes the library every night. The Windows app's site opens in a browser on that PC only; to use PlexMonitor from other devices at home, run it in Docker. To update, run a newer installer; your sign-in, settings and library are kept.

## What you need

- A Linux server with **Docker** and **Docker Compose**, on the same network as your Plex server
- **SSH access** to that server, only if you need to change the Plex sign-in, server or libraries after the first setup
- A **Plex account** that owns the Plex server (or has admin access to it)

## How access works

Everyone who can open the site at `http://<server>:8790/site/` can use **every tool**: Settings, Cleanup, collections, cover downloads and **Refresh now** (in **About**). There's no password, so anyone on your home network can change PlexMonitor's settings and, through Cleanup and collections, your Plex library. Other websites can't send changes, and your Plex token never reaches a browser.

The **setup page** (`/setup`) is open to any browser until the first setup is done. After that, the Plex sign-in, server and library choices can only be changed on the server itself or through an SSH tunnel (see **Changing setup later**). Other devices see a short note instead.

To keep other devices off the site entirely, set `PLEXMONITOR_BIND` to `127.0.0.1`.

## Install

1. On the server, make a folder and download the compose file into it:

   ```bash
   mkdir ~/plexmonitor && cd ~/plexmonitor
   curl -fsSLO https://raw.githubusercontent.com/mrpaulwasserman/plexmonitor-docker/main/docker-compose.yml
   ```

2. Edit `docker-compose.yml` if needed:
   - `TZ`: your time zone, for the nightly refresh (for example `Europe/London`)
   - `PLEXMONITOR_PORT`: a free port from 8787 to 8799 (default 8790)
   - `user`: the output of `id -u`:`id -g` on the server, so the files in `./data` belong to you

3. Start it:

   ```bash
   docker compose up -d
   docker logs plexmonitor        # shows: PLEXMONITOR: http://localhost:8790/
   ```

4. In any browser at home, open **http://&lt;server&gt;:8790/setup**. Sign in with Plex, choose your server and libraries, and let it build. The first build downloads every cover, so a large library can take several minutes. The server must be able to reach the Plex server.

5. When it's done, the site is at `http://<server>:8790/site/` for any device on your network.

The library refreshes itself every night at 3:30 (server time). To refresh sooner, open **About** on the site and click **Refresh now**.

## Settings

| Variable | Default | Meaning |
|---|---|---|
| `PLEXMONITOR_PORT` | `8790` | Port to listen on (8787–8799) |
| `PLEXMONITOR_BIND` | `0.0.0.0` in the compose file, `127.0.0.1` in the image | `0.0.0.0` lets every device at home use the site; `127.0.0.1` keeps it to the server (or an SSH tunnel) |
| `PLEXMONITOR_REFRESH_AT` | `03:30` | Daily refresh time (server local time, from `TZ`); leave empty to turn it off |
| `TZ` | `America/New_York` in the compose file | Time zone |

## Your data

Everything PlexMonitor keeps is in `./data` next to the compose file:

- `data/.plex-reports`: settings and your Plex sign-in
- `data/Plex Reports`: library pages, covers and logs

Back up that folder to keep everything, or delete it to start over. It holds your Plex sign-in, so keep it private.

## Update

```bash
cd ~/plexmonitor
docker compose pull
docker compose up -d
```

Your `data` folder is kept.

## Good to know

- **No "Ask Claude to fix" in Docker.** The Cleanup page lists problems and lets you exclude items; fixing them needs Claude Code on a Windows PC running PlexMonitor.
- **Changing setup later** (Plex sign-in, server or libraries): on your PC, open an SSH tunnel with the same port on both sides, `ssh -N -L 8790:127.0.0.1:8790 <user>@<server>`, then open `http://localhost:8790/setup`. Close the tunnel when you're done.
- **Logs:** open **About** on the site to read or download them, or run `docker logs plexmonitor`. They're also in `data/Plex Reports/logs`.

PlexMonitor isn't affiliated with or endorsed by Plex, Inc.

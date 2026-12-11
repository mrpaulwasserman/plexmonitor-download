# PlexMonitor for Docker

PlexMonitor turns your Plex Media Server into a library website: Movies, TV, Music and Audiobooks pages with covers, search and charts, a live **Now playing** view, your watch and listen history, and a Cleanup list of metadata problems. This repository has what you need to run it in Docker on a Linux server or NAS.

The image is published at **`ghcr.io/mrpaulwasserman/plexmonitor`**. It includes the built-in help videos.

## On Windows?

You don't need Docker. Download the Windows installer instead:

1. Go to the [latest release](https://github.com/mrpaulwasserman/plexmonitor-docker/releases/latest) and download **PlexMonitor-Setup-&lt;version&gt;.exe** under **Assets**.
2. Run it. If Windows shows "Windows protected your PC", click **More info**, then **Run anyway**. The installer isn't code-signed.
3. Follow the steps: sign in with Plex, choose your server and libraries, and let it build.

It runs on Windows 10 or 11 (64-bit), starts with Windows, keeps an icon by the clock, and refreshes the library every night. To update, run a newer installer; your sign-in, settings and library are kept.

## What you need

- A Linux server with **Docker** and **Docker Compose**, on the same network as your Plex server
- **SSH access** to that server from your PC, for the one-time setup
- A **Plex account** that owns the Plex server (or has admin access to it)

## How access works

For safety, PlexMonitor answers **setup, Settings and Cleanup fixes only from a browser on the same machine**, so nobody else on your network can change your Plex. To keep that true in Docker:

- the container uses **host networking**, so "the same machine" means the server, and
- you open the setup page from your PC through an **SSH tunnel**, which makes your browser count as local.

Other devices on your network can **view** the library site at `http://<server>:8790/site/`. They can't open setup or change anything. To turn viewing off, set `PLEXMONITOR_BIND` to `127.0.0.1`.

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

4. On your PC, open an SSH tunnel and leave that window open while you set up. Use the **same port number on both sides**:

   ```bash
   ssh -N -L 8790:127.0.0.1:8790 <user>@<server>
   ```

5. Open **http://localhost:8790/setup** on your PC. Sign in with Plex, choose your server and libraries, and let it build. The first build downloads every cover, so a large library can take several minutes. Your PC and the server must both be able to reach the Plex server.

6. When it's done, close the tunnel. The site stays at `http://<server>:8790/site/` for any device on your network.

The library refreshes itself every night at 3:30 (server time).

## Settings

| Variable | Default | Meaning |
|---|---|---|
| `PLEXMONITOR_PORT` | `8790` | Port to listen on (8787–8799) |
| `PLEXMONITOR_BIND` | `0.0.0.0` in the compose file, `127.0.0.1` in the image | `0.0.0.0` lets other devices view the site; `127.0.0.1` keeps it server/tunnel only |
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

- **No "Ask Claude to fix" in Docker.** The Cleanup page lists problems and lets you exclude items, but fixing them needs the Windows app or Claude Code.
- **Changing settings later:** open the SSH tunnel again and use the site's **Settings** button from `http://localhost:8790/site/`.
- **Logs:** `docker logs plexmonitor`, and the build logs in `data/Plex Reports/logs`.

PlexMonitor isn't affiliated with or endorsed by Plex, Inc.
